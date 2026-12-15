import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/design/app_skeleton.dart';

import '../../data/models/chat_source.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../../data/models/chat_message.dart';
import 'assistant_bubble.dart';
import 'chat_date_divider.dart';
import 'chat_message_item.dart';
import 'user_bubble.dart';

/// قائمة الرسائل.
/// - reverse: true → الرسائل الجديدة بتظهر تحت وبتبقى ظاهرة أثناء البث بدون أي scroll يدوي.
/// - بتراقب قائمة الـ ids فقط → ما بتنرسم من جديد مع كل كلمة بتوصل.
class ChatMessageList extends StatelessWidget {
  const ChatMessageList({super.key, this.onSourceTap});

  final ValueChanged<ChatSource>? onSourceTap;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ChatCubit, ChatState, List<String>>(
      selector: (state) => state.order,
      builder: (context, order) {
        final ready = context.select<ChatCubit, bool>((c) => c.state.isReady);
        if (!ready && order.isEmpty) {
          final now = DateTime.now();
          return AppSkeletonizer(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
              child: Column(
                children: [
                  UserBubble(
                    message: UserMessage(
                      id: 's1',
                      createdAt: now,
                      text: 'Loading your message',
                    ),
                  ),
                  SizedBox(height: 14.h),
                  AssistantBubble(
                    message: AssistantMessage(
                      id: 's2',
                      createdAt: now,
                      text: 'Loading the reply',
                      isStreaming: true,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return ListView.builder(
          reverse: true,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
          itemCount: order.length + 1, // +1: فاصل التاريخ بأعلى القائمة
          itemBuilder: (context, index) {
            if (index == order.length) {
              return const Padding(
                padding: EdgeInsets.only(top: 4),
                child: _DateHeader(),
              );
            }
            final id = order[order.length - 1 - index];
            return Padding(
              padding: EdgeInsets.only(top: 14.h),
              child: ChatMessageItem(
                key: ValueKey(id),
                id: id,
                onSourceTap: onSourceTap,
              ),
            );
          },
        );
      },
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ChatCubit, ChatState, DateTime?>(
      selector: (state) =>
          state.order.isEmpty ? null : state.byId[state.order.first]?.createdAt,
      builder: (context, time) =>
          time == null ? const SizedBox.shrink() : ChatDateDivider(time: time),
    );
  }
}
