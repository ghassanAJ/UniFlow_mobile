import 'package:equatable/equatable.dart';

import 'chat_source.dart';
import 'content_block.dart';

enum MessageFeedback { none, up, down }

/// أنواع رسائل الشات.
sealed class ChatMessage extends Equatable {
  const ChatMessage({required this.id, required this.createdAt});

  final String id;
  final DateTime createdAt;
}

class UserMessage extends ChatMessage {
  const UserMessage({
    required super.id,
    required super.createdAt,
    required this.text,
  });

  final String text;

  @override
  List<Object?> get props => [id, createdAt, text];
}

class AssistantMessage extends ChatMessage {
  const AssistantMessage({
    required super.id,
    required super.createdAt,
    this.text = '',
    this.blocks = const [],
    this.sources = const [],
    this.isStreaming = false,
    this.error,
    this.feedback = MessageFeedback.none,
    this.question,
    this.isLocal = false,
  });

  final String text;

  /// محتوى مُحلَّل جاهز للرسم (بيتحدّث مع البث).
  final List<ContentBlock> blocks;
  final List<ChatSource> sources;
  final bool isStreaming;
  final String? error;
  final MessageFeedback feedback;

  /// السؤال اللي هاي الرسالة جواب عنه (لزر إعادة المحاولة).
  final String? question;

  /// رسالة محلية (ترحيب) — بدون أزرار نسخ/تقييم.
  final bool isLocal;

  AssistantMessage copyWith({
    String? text,
    List<ContentBlock>? blocks,
    List<ChatSource>? sources,
    bool? isStreaming,
    String? error,
    bool clearError = false,
    MessageFeedback? feedback,
  }) => AssistantMessage(
    id: id,
    createdAt: createdAt,
    text: text ?? this.text,
    blocks: blocks ?? this.blocks,
    sources: sources ?? this.sources,
    isStreaming: isStreaming ?? this.isStreaming,
    error: clearError ? null : (error ?? this.error),
    feedback: feedback ?? this.feedback,
    question: question,
    isLocal: isLocal,
  );

  @override
  List<Object?> get props => [
    id,
    createdAt,
    text,
    blocks,
    sources,
    isStreaming,
    error,
    feedback,
    question,
    isLocal,
  ];
}

/// بطاقة "Quick Concept Check" (بتنولّد محلياً بعد أول جواب).
class QuickCheckMessage extends ChatMessage {
  const QuickCheckMessage({
    required super.id,
    required super.createdAt,
    required this.prompt,
  });

  final String prompt;

  @override
  List<Object?> get props => [id, createdAt, prompt];
}
