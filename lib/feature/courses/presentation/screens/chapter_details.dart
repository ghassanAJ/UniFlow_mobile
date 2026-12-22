import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/courses/data/models/chapter_model_response.dart';
import 'package:uniflow/feature/courses/data/models/chapter_models.dart';
import 'package:uniflow/feature/courses/data/source/remote/chapters_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/chapter_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/chapter_state.dart';
import 'package:uniflow/feature/home/data/model/learning_progress.dart';
import 'package:uniflow/feature/home/presentation/manager/learning_progress_cubit.dart';
import 'package:uniflow/feature/Video/presentation/pages/video_playing_page.dart';
import 'package:uniflow/feature/courses/presentation/screens/quiz_screen_args.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/chapter_app_bar.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/chapter_hero_card.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/chapter_quiz_card.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/chapter_status_row.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/current_lesson_card.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/glass_tab_switcher.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/lesson_file_tile.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/lesson_tile.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/lessons_header.dart';
import 'package:uniflow/feature/courses/presentation/widget/chapter/up_next_card.dart';

class ChapterOverviewScreen extends StatelessWidget {
  const ChapterOverviewScreen({
    super.key,
    required this.courseId,
    required this.chapterId,
    this.courseTitle,
    this.bottomSpace = 24,
  });

  final int courseId;
  final int chapterId;
  final String? courseTitle;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChapterCubit(
        remoteDataSource: di<ChaptersRemoteDataSource>(),
      )..getChapters(courseId),
      child: _ChapterOverviewView(
        courseId: courseId,
        chapterId: chapterId,
        courseTitle: courseTitle,
        bottomSpace: bottomSpace,
      ),
    );
  }
}

class _ChapterOverviewView extends StatelessWidget {
  const _ChapterOverviewView({
    required this.courseId,
    required this.chapterId,
    required this.courseTitle,
    required this.bottomSpace,
  });

  final int courseId;
  final int chapterId;
  final String? courseTitle;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChapterCubit, ChapterState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _ChapterLoadingScaffold(),
          loading: () => const _ChapterLoadingScaffold(),
          error: (message) => Scaffold(
            backgroundColor: AppColors.backgroundPrimary,
            appBar: ChapterAppBar(onMore: () {}, onProfile: () {}),
            body: Center(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGrey,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    TextButton(
                      onPressed: () =>
                          context.read<ChapterCubit>().getChapters(courseId),
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          success: (chapters) {
            final index = chapters.indexWhere((c) => c.id == chapterId);
            if (index < 0) {
              return Scaffold(
                backgroundColor: AppColors.backgroundPrimary,
                appBar: ChapterAppBar(onMore: () {}, onProfile: () {}),
                body: const Center(child: Text('Chapter not found')),
              );
            }

            final chapter = chapters[index];
            final next =
                index + 1 < chapters.length ? chapters[index + 1] : null;

            return _ChapterContent(
              chapter: chapter,
              nextChapter: next,
              courseId: courseId,
              courseTitle: courseTitle ?? 'Course',
              bottomSpace: bottomSpace,
            );
          },
        );
      },
    );
  }
}

class _ChapterLoadingScaffold extends StatelessWidget {
  const _ChapterLoadingScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: ChapterAppBar(onMore: () {}, onProfile: () {}),
      body: AppSkeletonizer(
        child: ListView(
          padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 24.h),
          children: [
            const ChapterStatusRow(
              statusText: 'Chapter 01',
              courseTitle: 'Course title',
            ),
            SizedBox(height: 12.h),
            const ChapterHeroCard(
              info: ChapterInfo(
                statusText: 'Chapter 01',
                courseTitle: 'Course title',
                progress: 0.4,
                title: '01 Chapter - Chapter title',
                description: 'Chapter description placeholder text.',
                videosCount: 3,
                totalMinutes: 40,
                quizzesCount: 1,
              ),
            ),
            SizedBox(height: 16.h),
            ChapterQuizCard(
              quiz: const ChapterQuiz(
                title: 'Chapter Quiz',
                questions: 10,
                points: 20,
                minutes: 15,
              ),
              onStart: () {},
            ),
            SizedBox(height: 18.h),
            const LessonsHeader(title: 'Chapter Video Lessons', trailing: 'All available'),
            SizedBox(height: 12.h),
            CurrentLessonCard(
              lesson: _skeletonLesson(current: true),
              onPlay: () {},
            ),
            SizedBox(height: 12.h),
            LessonTile(lesson: _skeletonLesson(), onPlay: () {}),
          ],
        ),
      ),
    );
  }
}

VideoLesson _skeletonLesson({bool current = false}) => VideoLesson(
  id: '0',
  part: 1,
  title: 'Video title',
  thumbnailUrl: '',
  minutes: 12,
  durationLabel: '12:00',
  isCurrent: current,
  watchedPercent: current ? 40 : null,
);

class _ChapterContent extends StatelessWidget {
  const _ChapterContent({
    required this.chapter,
    required this.nextChapter,
    required this.courseId,
    required this.courseTitle,
    required this.bottomSpace,
  });

  final ChapterModelResponse chapter;
  final ChapterModelResponse? nextChapter;
  final int courseId;
  final String courseTitle;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    final order = chapter.sortOrder ?? chapter.id;
    final totalMinutes = chapter.videos.fold<int>(
      0,
      (sum, v) => sum + (v.durationMinutes ?? 0),
    );
    final saved = di<LearningProgressCubit>().state;
    final sameChapter = saved != null &&
        saved.courseId == courseId &&
        saved.chapterId == chapter.id;
    final currentIndex = sameChapter && chapter.videos.isNotEmpty
        ? saved.videoIndex.clamp(0, chapter.videos.length - 1)
        : 0;

    final info = ChapterInfo(
      statusText: 'Chapter $order',
      courseTitle: courseTitle,
      progress: sameChapter ? saved.fraction : 0,
      title: '${order.toString().padLeft(2, '0')} Chapter - ${chapter.title}',
      description: chapter.description?.trim().isNotEmpty == true
          ? chapter.description!.trim()
          : 'No description available.',
      videosCount: chapter.videos.length,
      totalMinutes: totalMinutes,
      quizzesCount: chapter.quiz == null ? 0 : 1,
    );

    final quizModel = chapter.quiz;
    final quiz = quizModel == null
        ? null
        : ChapterQuiz(
            title: quizModel.title,
            questions: quizModel.questionsCount ?? 0,
            points: quizModel.fullMark ?? 0,
            minutes: quizModel.durationMinutes ?? 0,
          );

    final lessons = [
      for (var i = 0; i < chapter.videos.length; i++)
        VideoLesson(
          id: '${chapter.videos[i].id}',
          part: i + 1,
          title: chapter.videos[i].title?.trim().isNotEmpty == true
              ? chapter.videos[i].title!.trim()
              : 'Video ${i + 1}',
          thumbnailUrl:
              'https://picsum.photos/seed/chapter${chapter.id}v${chapter.videos[i].id}/400/300',
          minutes: chapter.videos[i].durationMinutes ?? 0,
          durationLabel: _formatMinutes(chapter.videos[i].durationMinutes),
          isCurrent: i == currentIndex,
          watchedPercent: sameChapter && saved.videoIndex == i
              ? (saved.fraction * 100).round()
              : null,
          url: BaseUrl.resolveMediaUrl(chapter.videos[i].url),
        ),
    ];

    final files = [
      for (final file in chapter.files)
        LessonFile(
          id: '${file.id}',
          name: file.title,
          size: file.type?.toUpperCase() ?? '',
          url: BaseUrl.resolveMediaUrl(file.url),
        ),
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.backgroundPrimary,
        appBar: ChapterAppBar(onMore: () {}, onProfile: () {}),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
                child: Column(
                  children: [
                    ChapterStatusRow(
                      statusText: info.statusText,
                      courseTitle: info.courseTitle,
                    ),
                    SizedBox(height: 12.h),
                    ChapterHeroCard(info: info),
                    if (quiz != null) ...[
                      SizedBox(height: 16.h),
                      ChapterQuizCard(
                        quiz: quiz,
                        onStart: () => context.push(
                          AppRoutes.quiz,
                          extra: QuizScreenArgs(
                            studentId: 's1',
                            topic: chapter.title,
                            numQuestions:
                                quiz.questions > 0 ? quiz.questions : 5,
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 18.h),
                    GlassTabSwitcher(
                      items: [
                        GlassTabItem(
                          'Videos',
                          Icons.play_circle_outline_rounded,
                          count: lessons.length,
                        ),
                        GlassTabItem(
                          'Files',
                          Icons.insert_drive_file_outlined,
                          count: files.length,
                        ),
                      ],
                    ),
                    SizedBox(height: 18.h),
                  ],
                ),
              ),
            ),
            _TabContent(
              lessons: lessons,
              files: files,
              courseId: courseId,
              chapterId: chapter.id,
              courseTitle: courseTitle,
              chapterTitle: chapter.title,
            ),
            if (nextChapter case final next?)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, bottomSpace.h),
                  child: UpNextCard(
                    title: 'Up Next: ${next.title}',
                    subtitle: 'Continue to the next chapter.',
                    onTap: () => context.push(
                      AppRoutes.chapterDetailsPath(courseId, next.id),
                      extra: courseTitle,
                    ),
                  ),
                ),
              )
            else
              SliverToBoxAdapter(child: SizedBox(height: bottomSpace.h)),
          ],
        ),
      ),
    );
  }

  static String _formatMinutes(int? minutes) {
    if (minutes == null || minutes <= 0) return '';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h <= 0) return '${m.toString().padLeft(2, '0')}:00';
    return '$h:${m.toString().padLeft(2, '0')}:00';
  }
}

Future<void> _openLessonFile(BuildContext context, LessonFile file) async {
  final raw = file.url?.trim() ?? '';
  if (raw.isEmpty) {
    _showFileMessage(context, 'File link is unavailable');
    return;
  }

  final uri = Uri.tryParse(raw);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
    _showFileMessage(context, 'Invalid file link');
    return;
  }

  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: AppSkeletonizer(
          child: LessonFileTile(
            file: LessonFile(id: '0', name: 'Chapter file.pdf', size: 'PDF'),
          ),
        ),
      ),
    ),
  );

  try {
    final dir = await getTemporaryDirectory();
    final ext = _fileExtension(raw, file.size);
    final safeName = file.name
        .trim()
        .replaceAll(RegExp(r'[^\w\.\-ء-ي]+', unicode: true), '_');
    final path = '${dir.path}/chapter_file_${file.id}_$safeName$ext';

    await Dio().download(raw, path);

    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();

    final result = await OpenFilex.open(path);
    if (result.type != ResultType.done && context.mounted) {
      _showFileMessage(
        context,
        result.message.isNotEmpty ? result.message : 'Could not open file',
      );
    }
  } catch (_) {
    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
      _showFileMessage(context, 'Could not download file');
    }
  }
}

String _fileExtension(String url, String typeHint) {
  final path = Uri.tryParse(url)?.path.toLowerCase() ?? '';
  final dot = path.lastIndexOf('.');
  if (dot != -1 && dot < path.length - 1) {
    final ext = path.substring(dot);
    if (RegExp(r'^\.[a-z0-9]{1,5}$').hasMatch(ext)) return ext;
  }
  final hint = typeHint.trim().toLowerCase();
  if (hint.isNotEmpty && !hint.contains(' ')) return '.$hint';
  return '.pdf';
}

void _openLessonVideo(
  BuildContext context,
  VideoLesson lesson, {
  required int courseId,
  required int chapterId,
  required String courseTitle,
  required String chapterTitle,
  required int index,
  required int total,
}) {
  final raw = lesson.url?.trim() ?? '';
  if (raw.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Video link is unavailable')),
    );
    return;
  }
  context.push(
    AppRoutes.videoPlayer,
    extra: VideoPlayArgs(
      title: lesson.title,
      url: raw,
      subtitle: courseTitle,
      progress: LearningProgress(
        courseId: courseId,
        chapterId: chapterId,
        courseTitle: courseTitle,
        chapterTitle: chapterTitle,
        videoTitle: lesson.title,
        videoUrl: raw,
        videoIndex: index,
        totalVideos: total,
        positionMs: 0,
        durationMs: 0,
      ),
    ),
  );
}

void _showFileMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class _TabContent extends StatelessWidget {
  const _TabContent({
    required this.lessons,
    required this.files,
    required this.courseId,
    required this.chapterId,
    required this.courseTitle,
    required this.chapterTitle,
  });

  final List<VideoLesson> lessons;
  final List<LessonFile> files;
  final int courseId;
  final int chapterId;
  final String courseTitle;
  final String chapterTitle;

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final isVideos = controller.index == 0;
        final count = isVideos ? lessons.length : files.length;

        return SliverMainAxisGroup(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                child: LessonsHeader(
                  title: isVideos ? 'Chapter Video Lessons' : 'Chapter Files',
                  trailing: count == 0 ? 'Empty' : 'All available',
                ),
              ),
            ),
            if (count == 0)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                  child: Text(
                    isVideos ? 'No videos yet' : 'No files yet',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textGrey,
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, i) {
                    final Widget item;
                    if (isVideos) {
                      final l = lessons[i];
                      void open() => _openLessonVideo(
                        context,
                        l,
                        courseId: courseId,
                        chapterId: chapterId,
                        courseTitle: courseTitle,
                        chapterTitle: chapterTitle,
                        index: i,
                        total: lessons.length,
                      );
                      item = l.isCurrent
                          ? CurrentLessonCard(lesson: l, onPlay: open)
                          : LessonTile(lesson: l, onPlay: open);
                    } else {
                      final file = files[i];
                      item = LessonFileTile(
                        file: file,
                        onTap: () => _openLessonFile(context, file),
                      );
                    }
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: item,
                    );
                  }, childCount: count),
                ),
              ),
          ],
        );
      },
    );
  }
}
