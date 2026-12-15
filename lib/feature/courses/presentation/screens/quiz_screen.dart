import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
import 'package:uniflow/feature/chat/data/datasources/quiz_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/cubit/quiz_cubit.dart';
import 'package:uniflow/feature/courses/presentation/cubit/quiz_state.dart';
import 'package:uniflow/feature/courses/presentation/screens/quiz_screen_args.dart';

// ═══════════════════════════════════════════════════════════════════════════
// ملف واحد — افصله بيدك حسب هالأقسام:
//   1) MODELS            → data/models/
//   2) SMALL WIDGETS     → widget/ (قابلة لإعادة الاستخدام)
//   3) COMPOSED WIDGETS  → widget/
//   4) SCREEN            → screens/
// ═══════════════════════════════════════════════════════════════════════════

// ───────────────────────────────────────────────────────────────────────────
// 1) MODELS
// ───────────────────────────────────────────────────────────────────────────

class QuizInfo {
  final String moduleLabel; // MODULE ASSESSMENT
  final String title;
  final String description;
  final int passingPercent;
  final Duration duration;

  const QuizInfo({
    required this.moduleLabel,
    required this.title,
    required this.description,
    required this.passingPercent,
    required this.duration,
  });
}

class QuizQuestionUi {
  final String id;
  final String title;
  final int points;
  final List<String> options;
  final int? correctIndex;
  final String explanation;

  const QuizQuestionUi({
    required this.id,
    required this.title,
    required this.options,
    this.points = 2,
    this.correctIndex,
    this.explanation = '',
  });
}

// ───────────────────────────────────────────────────────────────────────────
// 2) SMALL WIDGETS (قابلة لإعادة الاستخدام)
// ───────────────────────────────────────────────────────────────────────────

/// AppBar: رجوع + عنوان + مؤقّت + صورة المستخدم.
class QuizAppBar extends StatelessWidget implements PreferredSizeWidget {
  const QuizAppBar({
    super.key,
    this.title = 'Quiz',
    required this.timeText,
    this.onBack,
    this.onProfile,
    this.avatar,
  });

  final String title;
  final String timeText;
  final VoidCallback? onBack;
  final VoidCallback? onProfile;
  final ImageProvider? avatar;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundWhiteWidget,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        onPressed: onBack ?? () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(AppRoutes.home);
          }
        },
        icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textBlack),
      ),
      title: Text(
        title,
        style: AppTextStyles.s16w600.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textBlack,
        ),
      ),
      actions: [
        TimerChip(text: timeText),
        SizedBox(width: 8.w),
        Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: GestureDetector(
            onTap: onProfile,
            child: CircleAvatar(
              radius: 15.r,
              backgroundColor: AppColors.primary,
              backgroundImage: avatar,
              child: avatar == null
                  ? Icon(Icons.person, size: 16.sp, color: AppColors.iconWhite)
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

/// Chip المؤقّت: ⏱ 10:00
class TimerChip extends StatelessWidget {
  const TimerChip({super.key, required this.text, this.warning = false});

  final String text;

  /// لون تحذيري (مثلاً بآخر دقيقة).
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final color = warning ? AppColors.textRed : AppColors.primaryDark;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: warning ? AppColors.textRed.withAlpha(25) : AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 14.sp, color: color),
          SizedBox(width: 4.w),
          Text(
            text,
            style: AppTextStyles.s12w400.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip معلومات صغير (5 Questions / 10 Points / Passing: 80%).
class QuizInfoChip extends StatelessWidget {
  const QuizInfoChip({
    super.key,
    required this.label,
    required this.icon,
    this.outlined = false,
  });

  final String label;
  final IconData icon;

  /// الشكل المحدّد بإطار (مثل Passing).
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final color = outlined ? AppColors.primary : AppColors.primaryDark;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: outlined ? Colors.transparent : AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20.r),
        border: outlined ? Border.all(color: AppColors.primary) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.sp, color: color),
          SizedBox(width: 5.w),
          Text(
            label,
            style: AppTextStyles.s12w400.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// شريط تقدّم: Completion Progress ........ 1 of 5 Answered
class QuizProgress extends StatelessWidget {
  const QuizProgress({
    super.key,
    required this.answered,
    required this.total,
    this.label = 'Completion Progress',
  });

  final int answered;
  final int total;
  final String label;

  @override
  Widget build(BuildContext context) {
    final value = total == 0 ? 0.0 : answered / total;
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
              style: AppTextStyles.s12w400.copyWith(
                fontSize: 11.sp,
                color: AppColors.textGrey,
              ),
            ),
            const Spacer(),
            Text(
              '$answered of $total Answered',
              style: AppTextStyles.s12w400.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            builder: (_, v, __) => LinearProgressIndicator(
              value: v,
              minHeight: 6.h,
              backgroundColor: AppColors.track,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

/// Badge النقاط: 2 Points
class PointsBadge extends StatelessWidget {
  const PointsBadge({super.key, required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        '$points Points',
        style: AppTextStyles.s12w400.copyWith(
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }
}

/// خيار إجابة واحد: [A] نص ........ ○
class AnswerOption extends StatelessWidget {
  const AnswerOption({
    super.key,
    required this.letter,
    required this.text,
    required this.selected,
    required this.onTap,
    this.submitted = false,
    this.isCorrect = false,
  });

  final String letter;
  final String text;
  final bool selected;
  final VoidCallback? onTap;
  final bool submitted;
  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    Color bg = AppColors.backgroundDisabled;
    Color border = Colors.transparent;
    if (submitted) {
      if (isCorrect) {
        bg = const Color(0xFFE8F5E9);
        border = const Color(0xFF2E7D32);
      } else if (selected) {
        bg = const Color(0xFFFFEBEE);
        border = AppColors.textRed;
      }
    } else if (selected) {
      bg = AppColors.primarySoft;
      border = AppColors.primary;
    }

    return GestureDetector(
      onTap: submitted ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: border, width: 1.2),
        ),
        child: Row(
          children: [
            _LetterBadge(letter: letter, selected: selected || (submitted && isCorrect)),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.s14w500.copyWith(
                  fontSize: 13.sp,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: AppColors.textBlack,
                ),
              ),
            ),
            _RadioDot(selected: selected || (submitted && isCorrect)),
          ],
        ),
      ),
    );
  }
}

class _LetterBadge extends StatelessWidget {
  const _LetterBadge({required this.letter, required this.selected});

  final String letter;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 28.r,
      height: 28.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.borderBrand,
        ),
      ),
      child: Text(
        letter,
        style: AppTextStyles.s12w400.copyWith(
          fontWeight: FontWeight.w700,
          color: selected ? AppColors.textWhite : AppColors.textBlack,
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 20.r,
      height: 20.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.primary : Colors.transparent,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.borderSecondary,
          width: 1.5,
        ),
      ),
      child: selected
          ? Icon(Icons.check_rounded, size: 13.sp, color: AppColors.iconWhite)
          : null,
    );
  }
}

/// زر بتدرّج برتقالي (يدعم أيقونة قبل أو بعد النص).
class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leadingIcon,
    this.trailingIcon,
    this.colors = const [AppColors.primary, AppColors.secondary],
    this.height = 52,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  /// لون سادة: مرّر نفس اللون مرتين.
  final List<Color> colors;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        height: height.h,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(28.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withAlpha(70),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(28.r),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 18.sp, color: AppColors.textWhite),
                SizedBox(width: 8.w),
              ],
              Text(
                label,
                style: AppTextStyles.s14w600
                    .copyWith(color: AppColors.textWhite),
              ),
              if (trailingIcon != null) ...[
                SizedBox(width: 8.w),
                Icon(trailingIcon, size: 18.sp, color: AppColors.textWhite),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// 3) COMPOSED WIDGETS
// ───────────────────────────────────────────────────────────────────────────

/// هيدر الاختبار: عنوان + وصف + chips + تقدّم.
class QuizHeader extends StatelessWidget {
  const QuizHeader({
    super.key,
    required this.info,
    required this.questionsCount,
    required this.totalPoints,
    required this.answered,
  });

  final QuizInfo info;
  final int questionsCount;
  final int totalPoints;
  final int answered;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            info.moduleLabel.toUpperCase(),
            style: AppTextStyles.s12w400.copyWith(
              fontSize: 10.sp,
              letterSpacing: 1,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            info.title,
            style: AppTextStyles.s20w600.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textBlack,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            info.description,
            style: AppTextStyles.s12w400.copyWith(
              height: 1.5,
              color: AppColors.textGrey,
            ),
          ),
          SizedBox(height: 14.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              QuizInfoChip(
                label: '$questionsCount Questions',
                icon: Icons.help_outline_rounded,
              ),
              QuizInfoChip(
                label: '$totalPoints Points',
                icon: Icons.bolt_rounded,
              ),
              QuizInfoChip(
                label: 'Passing: ${info.passingPercent}%',
                icon: Icons.verified_outlined,
                outlined: true,
              ),
            ],
          ),
          SizedBox(height: 16.h),
          QuizProgress(answered: answered, total: questionsCount),
        ],
      ),
    );
  }
}

/// بطاقة سؤال: عنوان + نقاط + الخيارات.
class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.number,
    required this.question,
    required this.selectedIndex,
    required this.onSelected,
    this.submitted = false,
  });

  final int number; // يبدأ من 1
  final QuizQuestionUi question;
  final int? selectedIndex;
  final ValueChanged<int> onSelected;
  final bool submitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${number.toString().padLeft(2, '0')} - ${question.title}',
                  style: AppTextStyles.s14w600.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                    color: AppColors.textBlack,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              PointsBadge(points: question.points),
            ],
          ),
          SizedBox(height: 14.h),
          for (var i = 0; i < question.options.length; i++) ...[
            if (i > 0) SizedBox(height: 10.h),
            AnswerOption(
              letter: String.fromCharCode(65 + i), // A B C D ...
              text: question.options[i],
              selected: selectedIndex == i,
              submitted: submitted,
              isCorrect: question.correctIndex == i,
              onTap: () => onSelected(i),
            ),
          ],
          if (submitted && question.explanation.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Text(
              question.explanation,
              style: AppTextStyles.s12w400.copyWith(
                height: 1.45,
                color: AppColors.textGrey,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// بطاقة "Ready to wrap up?" بنهاية القائمة.
class QuizSubmitCard extends StatelessWidget {
  const QuizSubmitCard({super.key, required this.onSubmit});

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: AppColors.ligthPrimary,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primarySoft),
      ),
      child: Column(
        children: [
          Text(
            'Ready to wrap up?',
            style: AppTextStyles.s14w600.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textBlack,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Double check your selections. You can review your detailed '
            'explanation and earn course XP right away.',
            textAlign: TextAlign.center,
            style: AppTextStyles.s12w400.copyWith(
              height: 1.5,
              color: AppColors.textGrey,
            ),
          ),
          SizedBox(height: 16.h),
          GradientButton(
            label: 'Submit Answers',
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }
}

/// شريط التسليم الثابت أسفل الشاشة.
class QuizSubmitBar extends StatelessWidget {
  const QuizSubmitBar({super.key, required this.onSubmit});

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        border: Border(top: BorderSide(color: AppColors.borderBrand)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 10.h),
          child: GradientButton(
            label: 'Submit Answers',
            leadingIcon: Icons.check_circle_outline_rounded,
            colors: const [AppColors.primaryDark, AppColors.primaryDark],
            onPressed: onSubmit,
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// 4) SCREEN — Cubit + Dio → POST /api/quiz
// ───────────────────────────────────────────────────────────────────────────

/// شاشة كويز مولَّد من محاضرات الطالب عبر FastAPI.
class QuizScreen extends StatelessWidget {
  const QuizScreen({
    super.key,
    this.args = const QuizScreenArgs(),
    this.dio,
  });

  final QuizScreenArgs args;
  final Dio? dio;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final client = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 20),
                sendTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 120),
              ),
            );
        return QuizCubit(
          remote: QuizRemoteDataSource(dio: client),
          studentId: args.studentId,
          courseId: args.courseId,
          topic: args.topic,
          numQuestions: args.numQuestions,
        )..load();
      },
      child: const _QuizView(),
    );
  }
}

class _QuizView extends StatefulWidget {
  const _QuizView();

  @override
  State<_QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<_QuizView> {
  Timer? _timer;
  int _remaining = 0;
  bool _timerStarted = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _ensureTimer(CourseQuizState state) {
    if (_timerStarted || state.status != QuizStatus.ready) return;
    _timerStarted = true;
    _remaining = state.duration.inSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remaining <= 1) {
        _timer?.cancel();
        setState(() => _remaining = 0);
        context.read<QuizCubit>().submit(force: true);
      } else {
        setState(() => _remaining--);
      }
    });
  }

  String get _timeText {
    final m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _submit(BuildContext context, CourseQuizState state) async {
    final cubit = context.read<QuizCubit>();
    final unanswered = state.questions.length - state.selections.length;

    if (unanswered > 0) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.backgroundWhiteWidget,
          title: Text('Unanswered questions', style: AppTextStyles.s16w600),
          content: Text(
            'You still have $unanswered unanswered question(s). Submit anyway?',
            style: AppTextStyles.s14w400,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(
                'Review',
                style: AppTextStyles.s14w600.copyWith(color: AppColors.textGrey),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(
                'Submit',
                style: AppTextStyles.s14w600.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
      );
      if (ok != true || !context.mounted) return;
      cubit.submit(force: true);
    } else {
      cubit.submit();
    }

    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizCubit, CourseQuizState>(
      listenWhen: (p, c) =>
          p.status != c.status && c.status == QuizStatus.submitted,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Score: ${state.score}/${state.questions.length}'
              ' (${state.scorePercent}%)'
              '${state.passed ? ' — Passed' : ' — Keep practicing'}',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      builder: (context, state) {
        _ensureTimer(state);

        return Scaffold(
          backgroundColor: AppColors.backgroundPrimary,
          appBar: QuizAppBar(
            title: state.title.isEmpty ? 'Quiz' : state.title,
            timeText: state.status == QuizStatus.ready ||
                    state.status == QuizStatus.submitted
                ? _timeText
                : '--:--',
            onProfile: () {},
          ),
          bottomNavigationBar: state.status == QuizStatus.ready
              ? QuizSubmitBar(onSubmit: () => _submit(context, state))
              : null,
          body: switch (state.status) {
            QuizStatus.initial || QuizStatus.loading => AppSkeletonizer(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
                  children: [
                    QuizHeader(
                      info: const QuizInfo(
                        moduleLabel: 'Module Assessment',
                        title: 'Chapter quiz title',
                        description: 'Quiz description placeholder.',
                        passingPercent: 60,
                        duration: Duration(minutes: 15),
                      ),
                      questionsCount: 10,
                      totalPoints: 20,
                      answered: 0,
                    ),
                    SizedBox(height: 16.h),
                    QuestionCard(
                      number: 1,
                      question: const QuizQuestionUi(
                        id: '0',
                        title: 'Question title goes here',
                        options: ['Answer option', 'Answer option', 'Answer option'],
                      ),
                      selectedIndex: null,
                      onSelected: (_) {},
                    ),
                  ],
                ),
              ),
            QuizStatus.error => _QuizError(
                message: state.errorMessage ?? 'Something went wrong.',
                onRetry: () => context.read<QuizCubit>().load(),
              ),
            QuizStatus.ready || QuizStatus.submitted => _QuizBody(
                state: state,
                onSubmit: () => _submit(context, state),
              ),
          },
        );
      },
    );
  }
}

class _QuizBody extends StatelessWidget {
  const _QuizBody({required this.state, required this.onSubmit});

  final CourseQuizState state;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    final submitted = state.status == QuizStatus.submitted;
    final info = QuizInfo(
      moduleLabel: 'Module Assessment',
      title: state.title,
      description: state.topic.isNotEmpty
          ? 'Topic: ${state.topic}. Generated from your enrolled lectures.'
          : 'Test your comprehension from your enrolled lectures.',
      passingPercent: state.passingPercent,
      duration: state.duration,
    );
    final itemCount = state.questions.length + 2;

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
      itemCount: itemCount,
      separatorBuilder: (_, __) => SizedBox(height: 16.h),
      itemBuilder: (_, i) {
        if (i == 0) {
          return Column(
            children: [
              QuizHeader(
                info: info,
                questionsCount: state.questions.length,
                totalPoints: state.totalPoints,
                answered: state.answeredCount,
              ),
              if (submitted) ...[
                SizedBox(height: 16.h),
                _ScoreBanner(
                  score: state.score,
                  total: state.questions.length,
                  percent: state.scorePercent,
                  passed: state.passed,
                ),
              ],
            ],
          );
        }
        if (i == itemCount - 1) {
          if (submitted) return const SizedBox.shrink();
          return QuizSubmitCard(onSubmit: onSubmit);
        }
        final q = state.questions[i - 1];
        return QuestionCard(
          number: i,
          question: QuizQuestionUi(
            id: q.id,
            title: q.question,
            options: q.options,
            points: state.pointsPerQuestion,
            correctIndex: q.answerIndex,
            explanation: q.explanation,
          ),
          selectedIndex: state.selections[q.id],
          submitted: submitted,
          onSelected: (opt) => cubit.selectAnswer(q.id, opt),
        );
      },
    );
  }
}

class _ScoreBanner extends StatelessWidget {
  const _ScoreBanner({
    required this.score,
    required this.total,
    required this.percent,
    required this.passed,
  });

  final int score;
  final int total;
  final int percent;
  final bool passed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: passed ? const Color(0xFFE8F5E9) : AppColors.ligthPrimary,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: passed ? const Color(0xFF2E7D32) : AppColors.primarySoft,
        ),
      ),
      child: Text(
        'Your score: $score / $total  ($percent%)'
        '${passed ? ' — Passed' : ' — Below passing score'}',
        style: AppTextStyles.s14w600.copyWith(color: AppColors.textBlack),
      ),
    );
  }
}

class _QuizError extends StatelessWidget {
  const _QuizError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, size: 40.sp, color: AppColors.textGrey),
            SizedBox(height: 12.h),
            Text(
              message,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyles.s14w400.copyWith(color: AppColors.textGrey),
            ),
            SizedBox(height: 16.h),
            GradientButton(label: 'Try again', onPressed: onRetry, height: 48),
          ],
        ),
      ),
    );
  }
}