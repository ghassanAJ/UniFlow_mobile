import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/di/service_locator.dart';

import '../../data/models/chat_source.dart';
import '../../data/models/quick_action.dart';
import '../../data/repositories/chat_repository.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widget/chat_app_bar.dart';
import '../widget/chat_composer.dart';
import '../widget/chat_header_card.dart';
import '../widget/chat_message_list.dart';
import '../widget/course_filter_sheet.dart';
import '../widget/quick_actions_bar.dart';

/// شاشة محادثة الطالب مع الـ AI — Repository من service locator.
class ChatScreen extends StatelessWidget {
  const ChatScreen({
    super.key,
    this.quickActions = defaultQuickActions,
    this.dio,
    this.studentId,
    this.onSourceTap,
    this.onSessionExpired,
    this.onBack,
    this.onAttach,
    this.onMic,
  });

  final List<QuickAction> quickActions;
  final Dio? dio;
  final String? studentId;
  final ValueChanged<ChatSource>? onSourceTap;
  final VoidCallback? onSessionExpired;
  final VoidCallback? onBack;
  final VoidCallback? onAttach;
  final VoidCallback? onMic;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatCubit(
        repository: di<ChatRepository>(),
        studentId: studentId,
      )..init(),
      child: _ChatView(
        quickActions: quickActions,
        onSourceTap: onSourceTap,
        onSessionExpired: onSessionExpired,
        onBack: onBack,
        onAttach: onAttach,
        onMic: onMic,
      ),
    );
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView({
    required this.quickActions,
    this.onSourceTap,
    this.onSessionExpired,
    this.onBack,
    this.onAttach,
    this.onMic,
  });

  final List<QuickAction> quickActions;
  final ValueChanged<ChatSource>? onSourceTap;
  final VoidCallback? onSessionExpired;
  final VoidCallback? onBack;
  final VoidCallback? onAttach;
  final VoidCallback? onMic;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatCubit, ChatState>(
      listenWhen: (prev, curr) =>
          curr.event != null && curr.event?.id != prev.event?.id,
      listener: (context, state) {
        final e = state.event!;
        if (e.kind == ChatEventKind.sessionExpired) onSessionExpired?.call();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(e.message),
              behavior: SnackBarBehavior.floating,
            ),
          );
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundPrimary,
        appBar: ChatAppBar(onBack: onBack),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 10.h),
              child: ChatHeaderCard(
                onFilterTap: () => CourseFilterSheet.show(context),
              ),
            ),
            QuickActionsBar(actions: quickActions),
            SizedBox(height: 4.h),
            Expanded(child: ChatMessageList(onSourceTap: onSourceTap)),
            ChatComposer(onAttach: onAttach, onMic: onMic),
            // SizedBox(height: 50.h),
          ],
        ),
      ),
    );
  }
}
