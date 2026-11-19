import 'package:equatable/equatable.dart';

import '../../data/models/chat_course.dart';
import '../../data/models/chat_message.dart';

enum ChatEventKind { error, info, sessionExpired }

/// حدث لمرة وحدة للـ UI (SnackBar...). الـ id الفريد بيخلي BlocListener يشتغل مرة لكل حدث.
class ChatUiEvent extends Equatable {
  const ChatUiEvent({
    required this.id,
    required this.kind,
    required this.message,
  });

  final int id;
  final ChatEventKind kind;
  final String message;

  @override
  List<Object?> get props => [id];
}

/// state الشات.
///
/// الأداء: الرسائل مخزّنة كـ (order: ids) + (byId: map). الـ UI بيراقب `order` للقائمة،
/// وكل فقاعة بتراقب رسالتها هي فقط → أثناء البث بترسم الفقاعة الجارية بس، مش القائمة كلها.
class ChatState extends Equatable {
  const ChatState({
    required this.sessionId,
    this.order = const [],
    this.byId = const {},
    this.isStreaming = false,
    this.isReady = false,
    this.studentName = '',
    this.courses = const [],
    this.selectedCourseId,
    this.online = false,
    this.modelName = '',
    this.event,
  });

  factory ChatState.initial({required String sessionId}) =>
      ChatState(sessionId: sessionId);

  final String sessionId;
  final List<String> order;
  final Map<String, ChatMessage> byId;
  final bool isStreaming;
  final bool isReady;
  final String studentName;
  final List<ChatCourse> courses;
  final String? selectedCourseId;
  final bool online;
  final String modelName;
  final ChatUiEvent? event;

  ChatCourse? get selectedCourse {
    final id = selectedCourseId;
    if (id == null) return null;
    for (final c in courses) {
      if (c.courseId == id) return c;
    }
    return null;
  }

  ChatMessage? messageAt(int index) => byId[order[index]];

  ChatState copyWith({
    String? sessionId,
    List<String>? order,
    Map<String, ChatMessage>? byId,
    bool? isStreaming,
    bool? isReady,
    String? studentName,
    List<ChatCourse>? courses,
    String? selectedCourseId,
    bool clearCourse = false,
    bool? online,
    String? modelName,
    ChatUiEvent? event,
  }) => ChatState(
    sessionId: sessionId ?? this.sessionId,
    order: order ?? this.order,
    byId: byId ?? this.byId,
    isStreaming: isStreaming ?? this.isStreaming,
    isReady: isReady ?? this.isReady,
    studentName: studentName ?? this.studentName,
    courses: courses ?? this.courses,
    selectedCourseId: clearCourse
        ? null
        : (selectedCourseId ?? this.selectedCourseId),
    online: online ?? this.online,
    modelName: modelName ?? this.modelName,
    event: event ?? this.event,
  );

  ChatState addMessages(List<ChatMessage> messages, {bool? isStreaming}) =>
      copyWith(
        order: [...order, for (final m in messages) m.id],
        byId: {...byId, for (final m in messages) m.id: m},
        isStreaming: isStreaming,
      );

  ChatState replaceMessage(ChatMessage message) =>
      copyWith(byId: {...byId, message.id: message});

  ChatState removeMessage(String id) => copyWith(
    order: [
      for (final e in order)
        if (e != id) e,
    ],
    byId: {...byId}..remove(id),
  );

  @override
  List<Object?> get props => [
    sessionId,
    order,
    byId,
    isStreaming,
    isReady,
    studentName,
    courses,
    selectedCourseId,
    online,
    modelName,
    event,
  ];
}
