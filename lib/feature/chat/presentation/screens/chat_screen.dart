import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';

import '../../data/datasources/chat_remote_data_source.dart';
import '../../data/datasources/quiz_remote_data_source.dart';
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

/// شاشة محادثة الطالب مع الـ AI.
///
/// بتربط فقط API السؤال عبر Dio. إذا في `ChatRepository` فوقها بيستخدمه،
/// وإلا بينشئ `ChatRepositoryImpl` + `ChatRemoteDataSource` تلقائياً.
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
    final existing = _maybeRepo(context);

    final body = BlocProvider(
      create: (ctx) => ChatCubit(
        repository: existing ?? ctx.read<ChatRepository>(),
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

    if (existing != null) return body;

    return RepositoryProvider<ChatRepository>(
      create: (_) {
        final client = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 20),
                sendTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 120),
              ),
            );
        return ChatRepositoryImpl(
          ChatRemoteDataSource(dio: client),
          QuizRemoteDataSource(dio: client),
        );
      },
      child: body,
    );
  }

  ChatRepository? _maybeRepo(BuildContext context) {
    try {
      return context.read<ChatRepository>();
    } catch (_) {
      return null;
    }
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
