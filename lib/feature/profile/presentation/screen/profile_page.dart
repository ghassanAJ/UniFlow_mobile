import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/design/design_system.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/Auth/data/model/user_model.dart';
import 'package:uniflow/feature/Auth/data/models/me_model_response.dart';
import 'package:uniflow/feature/Auth/data/source/remote/session_remote_data_source.dart';
import 'package:uniflow/feature/Auth/presentation/manager/cubit/logout_cubit.dart';
import 'package:uniflow/feature/Auth/presentation/manager/cubit/logout_state.dart';
import 'package:uniflow/feature/Auth/presentation/manager/cubit/me_cubit.dart';
import 'package:uniflow/feature/Auth/presentation/manager/cubit/me_state.dart';
import 'package:uniflow/feature/profile/data/models/profile_data.dart';
import 'package:uniflow/feature/profile/presentation/widget/profile_header_card.dart';
import 'package:uniflow/feature/profile/presentation/widget/profile_standing_card.dart';
import 'package:uniflow/feature/profile/presentation/widget/profile_stat_card.dart';
import 'package:uniflow/feature/profile/presentation/widget/profile_streak_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.data = demoProfile,
    this.onEdit,
    this.onLogout,
    this.onNotifications,
    this.onSavedCourses,
    this.onDownloads,
    this.onPrivacy,
    this.onTerms,
    this.onAbout,
    this.onDarkModeChanged,
  });

  final ProfileData data;
  final VoidCallback? onEdit;
  final VoidCallback? onLogout;
  final VoidCallback? onNotifications;
  final VoidCallback? onSavedCourses;
  final VoidCallback? onDownloads;
  final VoidCallback? onPrivacy;
  final VoidCallback? onTerms;
  final VoidCallback? onAbout;
  final ValueChanged<bool>? onDarkModeChanged;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _dark = false;

  void _toggleLanguage() {
    final isArabic = context.locale.languageCode == 'ar';
    context.setLocale(Locale(isArabic ? 'en' : 'ar'));
  }

  ProfileData _profileFromMe(MeModelResponse user) {
    final base = widget.data;
    return ProfileData(
      fullName: user.name.isEmpty ? base.fullName : user.name,
      email: user.email ?? base.email,
      university: base.university,
      college: user.college?.name ?? base.college,
      yearLabel: user.universityId ?? base.yearLabel,
      badge: user.role ?? base.badge,
      avatarUrl: base.avatarUrl,
      semester: base.semester,
      overallPercent: base.overallPercent,
      grade: base.grade,
      standingNote: base.standingNote,
      quizzesPassed: base.quizzesPassed,
      quizzesTotal: base.quizzesTotal,
      quizzesAvgPercent: base.quizzesAvgPercent,
      videosWatched: base.videosWatched,
      videosTotal: base.videosTotal,
      streakDays: base.streakDays,
      studyHours: base.studyHours,
      savedCourses: base.savedCourses,
      downloadsSize: base.downloadsSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              MeCubit(remoteDataSource: di<SessionRemoteDataSource>())
                ..getMe(),
        ),
        BlocProvider(
          create: (_) =>
              LogoutCubit(remoteDataSource: di<SessionRemoteDataSource>()),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<MeCubit, MeState>(
            listener: (context, state) {
              state.whenOrNull(
                success: (user) {
                  context.read<AppCubit>().updateUser(
                    UserDataModel(
                      id: user.id,
                      name: user.name,
                      universityId: user.universityId ?? '',
                      email: user.email ?? '',
                      role: user.role ?? '',
                    ),
                  );
                },
              );
            },
          ),
          BlocListener<LogoutCubit, LogoutState>(
            listener: (context, state) {
              state.whenOrNull(
                success: (_) async {
                  await context.read<AppCubit>().logout();
                  widget.onLogout?.call();
                  if (!context.mounted) return;
                  context.go(AppRoutes.login);
                },
                error: (message) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message)),
                  );
                },
              );
            },
          ),
        ],
        child: BlocBuilder<MeCubit, MeState>(
          builder: (context, meState) => _ProfileBody(
            data: meState.maybeWhen(
              success: _profileFromMe,
              orElse: () => widget.data,
            ),
            headerLoading: meState.maybeWhen(
              initial: () => true,
              loading: () => true,
              orElse: () => false,
            ),
            meError: meState.maybeWhen(
              error: (message) => message,
              orElse: () => null,
            ),
            onRetryMe: () => context.read<MeCubit>().getMe(),
            dark: _dark,
            onDarkChanged: (value) {
              setState(() => _dark = value);
              widget.onDarkModeChanged?.call(value);
            },
            onToggleLanguage: _toggleLanguage,
            onEdit: widget.onEdit,
            onNotifications: widget.onNotifications,
            onSavedCourses: widget.onSavedCourses,
            onDownloads: widget.onDownloads,
            onPrivacy: widget.onPrivacy,
            onTerms: widget.onTerms,
            onAbout: widget.onAbout,
          ),
        ),
      ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({
    required this.data,
    required this.headerLoading,
    required this.meError,
    required this.onRetryMe,
    required this.dark,
    required this.onDarkChanged,
    required this.onToggleLanguage,
    this.onEdit,
    this.onNotifications,
    this.onSavedCourses,
    this.onDownloads,
    this.onPrivacy,
    this.onTerms,
    this.onAbout,
  });

  final ProfileData data;
  final bool headerLoading;
  final String? meError;
  final VoidCallback onRetryMe;
  final bool dark;
  final ValueChanged<bool> onDarkChanged;
  final VoidCallback onToggleLanguage;
  final VoidCallback? onEdit;
  final VoidCallback? onNotifications;
  final VoidCallback? onSavedCourses;
  final VoidCallback? onDownloads;
  final VoidCallback? onPrivacy;
  final VoidCallback? onTerms;
  final VoidCallback? onAbout;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final d = data;
    context.locale;

    final pagePad = context.pagePadding;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                pagePad.left,
                AppSpacing.sm.h,
                pagePad.right,
                AppSpacing.sm.h,
              ),
              child: DsSectionHeader(
                title: 'profile.title'.tr(),
                titleRole: DsTextRole.headline,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DsIconButton(
                      icon: Icons.notifications_none_rounded,
                      variant: DsIconButtonVariant.ghost,
                      onPressed: onNotifications,
                    ),
                    SizedBox(width: AppSpacing.sm.w),
                    DsAvatar(
                      size: AvatarSize.sm,
                      imageUrl: d.avatarUrl,
                      initials: d.initials,
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  pagePad.left,
                  AppSpacing.xs.h,
                  pagePad.right,
                  context.bottomNavClearance,
                ),
                children: [
                  DsSectionHeader(
                    title: 'profile.settings'.tr(),
                    trailing: DsButton(
                      label: 'profile.edit'.tr(),
                      leading: Icons.edit_outlined,
                      variant: DsButtonVariant.secondary,
                      size: DsButtonSize.sm,
                      onPressed: onEdit,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  if (meError != null) ...[
                    DsText(
                      meError!,
                      role: DsTextRole.caption,
                      color: colors.accent,
                    ),
                    TextButton(
                      onPressed: onRetryMe,
                      child: const Text('Try again'),
                    ),
                  ],
                  AppSkeletonizer(
                    enabled: headerLoading,
                    child: ProfileHeaderCard(data: d),
                  ),
                  SizedBox(height: AppSpacing.lg.h),
                  DsSectionHeader(
                    title: 'profile.academicPerformance'.tr(),
                    icon: Icons.show_chart_rounded,
                    trailing: DsBadge(
                      label: d.semester,
                      backgroundColor: colors.primarySoft,
                      foregroundColor: colors.accent,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  ProfileStandingCard(data: d),
                  SizedBox(height: AppSpacing.md.h),
                  DsResponsiveRow(
                    children: [
                      ProfileStatCard(
                        icon: Icons.quiz_outlined,
                        title: 'profile.quizzesPerformance'.tr(),
                        value: '${d.quizzesPassed}/${d.quizzesTotal}',
                        caption: 'profile.quizzesPassed'.tr(
                          args: ['${d.quizzesAvgPercent}'],
                        ),
                        ratio: d.quizzesRatio,
                        barColor: colors.primary,
                      ),
                      ProfileStatCard(
                        icon: Icons.play_circle_outline_rounded,
                        title: 'profile.watchedVideos'.tr(),
                        value: '${d.videosWatched}/${d.videosTotal}',
                        caption: 'profile.completion'.tr(
                          args: ['${(d.videosRatio * 100).round()}'],
                        ),
                        ratio: d.videosRatio,
                        barColor: colors.accent,
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  ProfileStreakCard(data: d),
                  SizedBox(height: AppSpacing.lg.h),
                  DsSectionHeader(
                    title: 'profile.settingsPreferences'.tr(),
                    icon: Icons.tune_rounded,
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  _group([
                    DsListTile(
                      icon: Icons.bookmark_border_rounded,
                      title: 'profile.savedCourses'.tr(),
                      trailing: DsBadge(
                        label: 'profile.coursesCount'.tr(
                          args: ['${d.savedCourses}'],
                        ),
                        backgroundColor: colors.surfaceMuted,
                        foregroundColor: colors.textSecondary,
                      ),
                      onTap: onSavedCourses,
                    ),
                    DsListTile(
                      icon: Icons.download_for_offline_outlined,
                      title: 'profile.downloads'.tr(),
                      subtitle: 'profile.downloadsSubtitle'.tr(),
                      trailing: DsBadge(
                        label: d.downloadsSize,
                        backgroundColor: colors.surfaceMuted,
                        foregroundColor: colors.textSecondary,
                      ),
                      onTap: onDownloads,
                    ),
                  ]),
                  SizedBox(height: AppSpacing.md.h),
                  _group([
                    DsListTile(
                      icon: Icons.language_rounded,
                      title: 'profile.languages'.tr(),
                      showChevron: false,
                      trailing: DsBadge(
                        label: 'profile.currentLanguage'.tr(),
                        backgroundColor: colors.primarySoft,
                        foregroundColor: colors.accent,
                      ),
                      onTap: onToggleLanguage,
                    ),
                    DsListTile(
                      icon: Icons.nightlight_round_outlined,
                      title: 'profile.colorsMode'.tr(),
                      subtitle: dark
                          ? 'profile.darkActive'.tr()
                          : 'profile.lightActive'.tr(),
                      showChevron: false,
                      trailing: DsSwitch(
                        value: dark,
                        onChanged: onDarkChanged,
                      ),
                    ),
                  ]),
                  SizedBox(height: AppSpacing.md.h),
                  _group([
                    DsListTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'profile.privacyPolicy'.tr(),
                      onTap: onPrivacy,
                    ),
                    DsListTile(
                      icon: Icons.description_outlined,
                      title: 'profile.terms'.tr(),
                      onTap: onTerms,
                    ),
                    DsListTile(
                      icon: Icons.info_outline_rounded,
                      title: 'profile.aboutUs'.tr(),
                      onTap: onAbout,
                    ),
                  ]),
                  SizedBox(height: AppSpacing.lg.h),
                  BlocBuilder<LogoutCubit, LogoutState>(
                    builder: (context, state) {
                      final loggingOut = state.maybeWhen(
                        loading: () => true,
                        orElse: () => false,
                      );
                      return DsButton(
                        label: 'profile.logout'.tr(),
                        leading: Icons.logout_rounded,
                        variant: DsButtonVariant.secondary,
                        size: DsButtonSize.lg,
                        expanded: true,
                        foregroundColor: colors.accent,
                        onPressed: loggingOut
                            ? null
                            : () => context.read<LogoutCubit>().logout(),
                      );
                    },
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  Center(
                    child: DsText(
                      'profile.appVersion'.tr(args: ['2.4.1 (Build 420)']),
                      role: DsTextRole.overline,
                      color: colors.textMuted,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _group(List<Widget> tiles) {
    return DsCard(
      padding: EdgeInsets.zero,
      child: Column(children: tiles),
    );
  }
}
