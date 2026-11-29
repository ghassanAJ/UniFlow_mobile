import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/chat_message.dart';
import '../../data/models/chat_source.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import 'assistant_bubble.dart';
import 'quick_check_card.dart';
import 'quiz_message_card.dart';
import 'user_bubble.dart';

/// عنصر واحد بالقائمة. بيراقب رسالته هي فقط (BlocSelector) →
/// أثناء البث بترجع ترسم هالفقاعة بس، مش كل الرسائل.
class ChatMessageItem extends StatelessWidget {
  const ChatMessageItem({super.key, required this.id, this.onSourceTap});

  final String id;
  final ValueChanged<ChatSource>? onSourceTap;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: BlocSelector<ChatCubit, ChatState, ChatMessage?>(
        selector: (state) => state.byId[id],
        builder: (context, message) {
          return switch (message) {
            UserMessage m => UserBubble(message: m),
            AssistantMessage m => AssistantBubble(
              message: m,
              onSourceTap: onSourceTap,
            ),
            QuickCheckMessage m => QuickCheckCard(message: m),
            QuizMessage m => QuizMessageCard(
              message: m,
              onSourceTap: onSourceTap,
            ),
            null => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
