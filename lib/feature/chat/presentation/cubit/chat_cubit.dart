import 'dart:async';
import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/chat_exception.dart';
import '../../data/models/chat_message.dart';
import '../../data/models/chat_source.dart';
import '../../data/models/content_block.dart';
import '../../data/models/quick_action.dart';
import '../../data/parsing/markdown_lite_parser.dart';
import '../../data/repositories/chat_repository.dart';
import 'chat_state.dart';

String _defaultSessionId() =>
    's${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
    '${Random().nextInt(1 << 30).toRadixString(36)}';

/// Cubit الشات — `/api/chat` للأسئلة + `/api/quiz` للكويز المنظم.
class ChatCubit extends Cubit<ChatState> {
  ChatCubit({
    required ChatRepository repository,
    this.studentId,
    DateTime Function()? clock,
    String Function()? sessionIdFactory,
  }) : _repo = repository,
       _clock = clock ?? DateTime.now,
       _newSessionId = sessionIdFactory ?? _defaultSessionId,
       super(
         ChatState.initial(
           sessionId: (sessionIdFactory ?? _defaultSessionId)(),
         ),
       );

  final ChatRepository _repo;
  final String? studentId;
  final DateTime Function() _clock;
  final String Function() _newSessionId;

  int _seq = 0;
  int _eventSeq = 0;
  bool _quickCheckShown = false;
  String? _pendingAssistantId;
  bool _cancelled = false;

  String _nextId() => 'm${_seq++}';

  void _set(ChatState s) {
    if (!isClosed) emit(s);
  }

  ChatState _withEvent(ChatState s, ChatEventKind kind, String message) =>
      s.copyWith(
        event: ChatUiEvent(id: ++_eventSeq, kind: kind, message: message),
      );

  Future<void> init() async {
    if (state.isReady) return;
    _set(
      state.copyWith(isReady: true, online: true).addMessages([_greeting()]),
    );
  }

  AssistantMessage _greeting() {
    final displayName = state.studentName.trim().isNotEmpty
        ? state.studentName.trim()
        : 'there';
    final list = state.courses;

    final String target;
    if (list.length == 1) {
      target = list.first.title;
    } else if (list.isEmpty) {
      target = 'your courses';
    } else {
      target = '${list.length} enrolled courses';
    }

    final runs = <TextRun>[
      TextRun('Hello $displayName! I’m synchronized with your syllabus for '),
      TextRun(target, bold: true, highlight: true),
      const TextRun(
        '. Ask me to clarify lecture notes, break down tricky calculations, '
        'or run mock quizzes!',
      ),
    ];
    return AssistantMessage(
      id: 'greeting',
      createdAt: _clock(),
      text: runs.map((r) => r.text).join(),
      blocks: [ParagraphBlock(runs)],
      isLocal: true,
    );
  }

  Future<void> send(String raw) async {
    final question = raw.trim();
    if (question.isEmpty || state.isStreaming) return;

    final now = _clock();
    final user = UserMessage(id: _nextId(), createdAt: now, text: question);
    final assistant = AssistantMessage(
      id: _nextId(),
      createdAt: now,
      isStreaming: true,
      question: question,
    );
    _set(state.addMessages([user, assistant], isStreaming: true));
    await _ask(assistant.id, question);
  }

  void sendQuickAction(QuickAction action) {
    if (action.usesQuizApi) {
      unawaited(
        generateQuiz(
          topic: state.selectedCourse?.title,
          numQuestions: action.numQuestions,
        ),
      );
      return;
    }
    unawaited(send(action.prompt));
  }

  /// توليد كويز MCQ منظم عبر `POST /api/quiz` ويعرضه داخل الشات.
  Future<void> generateQuiz({
    String? topic,
    int numQuestions = 5,
  }) async {
    if (state.isStreaming) return;

    final now = _clock();
    final label = 'Practice Exam ($numQuestions questions)';
    final user = UserMessage(id: _nextId(), createdAt: now, text: label);
    final placeholder = AssistantMessage(
      id: _nextId(),
      createdAt: now,
      isStreaming: true,
      question: label,
    );
    _set(state.addMessages([user, placeholder], isStreaming: true));
    _pendingAssistantId = placeholder.id;
    _cancelled = false;

    try {
      final quiz = await _repo.generateQuiz(
        studentId: studentId,
        courseId: state.selectedCourseId,
        topic: topic,
        numQuestions: numQuestions,
      );
      if (_cancelled || isClosed) return;

      _pendingAssistantId = null;
      _set(
        state
            .replaceMessage(
              QuizMessage(
                id: placeholder.id,
                createdAt: now,
                title: quiz.title,
                topic: quiz.topic,
                questions: quiz.questions,
                sources: _dedupe(quiz.sources),
              ),
            )
            .copyWith(isStreaming: false),
      );
    } on ChatException catch (e) {
      if (_cancelled || isClosed) return;
      _finishError(placeholder.id, e);
    } catch (_) {
      if (_cancelled || isClosed) return;
      _finishError(placeholder.id, const ChatException.unknown());
    }
  }

  void selectQuizOption(String messageId, int questionIndex, int optionIndex) {
    final m = state.byId[messageId];
    if (m is! QuizMessage || m.submitted) return;
    if (questionIndex < 0 || questionIndex >= m.questions.length) return;
    final next = Map<int, int>.from(m.selections)..[questionIndex] = optionIndex;
    _set(state.replaceMessage(m.copyWith(selections: next)));
  }

  void submitQuiz(String messageId) {
    final m = state.byId[messageId];
    if (m is! QuizMessage || m.submitted) return;
    if (m.selections.length < m.questions.length) {
      _set(
        _withEvent(
          state,
          ChatEventKind.info,
          'Answer all ${m.questions.length} questions first.',
        ),
      );
      return;
    }
    _set(state.replaceMessage(m.copyWith(submitted: true)));
  }

  Future<void> retry(String assistantId) async {
    final m = state.byId[assistantId];
    if (m is! AssistantMessage || m.question == null || state.isStreaming) {
      return;
    }
    if (m.question!.startsWith('Practice Exam')) {
      _set(state.removeMessage(assistantId).copyWith(isStreaming: false));
      await generateQuiz();
      return;
    }
    _set(
      state
          .replaceMessage(
            m.copyWith(
              text: '',
              blocks: const [],
              sources: const [],
              isStreaming: true,
              clearError: true,
            ),
          )
          .copyWith(isStreaming: true),
    );
    await _ask(assistantId, m.question!);
  }

  void stop() {
    if (!state.isStreaming) return;
    _cancelled = true;
    _repo.cancel();

    final id = _pendingAssistantId;
    _pendingAssistantId = null;
    var next = state.copyWith(isStreaming: false);
    if (id != null) {
      final m = state.byId[id];
      if (m is AssistantMessage) {
        next = next.replaceMessage(
          m.copyWith(
            isStreaming: false,
            error: m.text.isEmpty ? 'Stopped.' : null,
          ),
        );
      }
    }
    _set(next);
  }

  Future<void> _ask(String assistantId, String question) async {
    _pendingAssistantId = assistantId;
    _cancelled = false;

    try {
      final response = await _repo.asks(
        question: question,
        sessionId: state.sessionId,
        courseId: state.selectedCourseId,
        studentId: studentId,
      );
      if (_cancelled || isClosed) return;
      _finishOk(assistantId, response.answer, response.sources);
    } on ChatException catch (e) {
      if (_cancelled || isClosed) return;
      if (e.message == 'Stopped.') {
        stop();
        return;
      }
      _finishError(assistantId, e);
    } catch (_) {
      if (_cancelled || isClosed) return;
      _finishError(assistantId, const ChatException.unknown());
    }
  }

  void _finishOk(String id, String answer, List<ChatSource> sources) {
    _pendingAssistantId = null;
    final m = state.byId[id];
    if (m is! AssistantMessage) return;

    var next = state
        .replaceMessage(
          m.copyWith(
            text: answer,
            blocks: parseMarkdownLite(answer),
            sources: _dedupe(sources),
            isStreaming: false,
            clearError: true,
          ),
        )
        .copyWith(isStreaming: false);

    if (!_quickCheckShown && sources.isNotEmpty) {
      _quickCheckShown = true;
      next = next.addMessages([
        QuickCheckMessage(
          id: _nextId(),
          createdAt: _clock(),
          prompt: quickCheckPrompt,
        ),
      ]);
    }
    _set(next);
  }

  void _finishError(String id, ChatException error) {
    _pendingAssistantId = null;
    final m = state.byId[id];
    var next = state.copyWith(isStreaming: false);
    if (m is AssistantMessage) {
      next = next.replaceMessage(
        m.copyWith(
          isStreaming: false,
          error: error.message,
        ),
      );
    }
    next = _withEvent(next, _kindOf(error), error.message);
    _set(next);
  }

  ChatEventKind _kindOf(ChatException e) => e.kind == ChatErrorKind.unauthorized
      ? ChatEventKind.sessionExpired
      : ChatEventKind.error;

  List<ChatSource> _dedupe(List<ChatSource> sources) {
    final seen = <String>{};
    final out = <ChatSource>[];
    for (final s in sources) {
      if (seen.add('${s.fileName}|${s.page}')) out.add(s);
      if (out.length == 3) break;
    }
    return out;
  }

  void selectCourse(String? courseId) {
    if (courseId == state.selectedCourseId) return;
    _set(
      courseId == null
          ? state.copyWith(clearCourse: true)
          : state.copyWith(selectedCourseId: courseId),
    );
  }

  Future<void> newChat() async {
    if (state.isStreaming) stop();
    _quickCheckShown = false;

    final fresh = ChatState(
      sessionId: _newSessionId(),
      isReady: true,
      studentName: state.studentName,
      courses: state.courses,
      selectedCourseId: state.selectedCourseId,
      online: state.online,
      modelName: state.modelName,
    ).addMessages([_greeting()]);
    _set(fresh);
  }

  void startQuickCheck(String messageId) {
    final m = state.byId[messageId];
    if (m is! QuickCheckMessage || state.isStreaming) return;
    _set(state.removeMessage(messageId));
    unawaited(send(m.prompt));
  }

  void dismissQuickCheck(String messageId) =>
      _set(state.removeMessage(messageId));

  void setFeedback(String messageId, MessageFeedback feedback) {
    final m = state.byId[messageId];
    if (m is! AssistantMessage) return;
    _set(
      state.replaceMessage(
        m.copyWith(
          feedback: m.feedback == feedback ? MessageFeedback.none : feedback,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _repo.cancel();
    return super.close();
  }
}
