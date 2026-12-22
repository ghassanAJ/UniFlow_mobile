import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
import 'package:uniflow/feature/home/data/model/learning_progress.dart';
import 'package:uniflow/feature/home/presentation/manager/learning_progress_cubit.dart';
import 'package:video_player/video_player.dart';

class VideoPlayArgs {
  const VideoPlayArgs({
    required this.title,
    required this.url,
    this.subtitle,
    this.startAt,
    this.progress,
  });

  final String title;
  final String url;
  final String? subtitle;
  final Duration? startAt;
  final LearningProgress? progress;
}

class VideoPlayingPage extends StatefulWidget {
  const VideoPlayingPage({super.key, required this.args});

  final VideoPlayArgs args;

  @override
  State<VideoPlayingPage> createState() => _VideoPlayingPageState();
}

class _VideoPlayingPageState extends State<VideoPlayingPage> {
  static const _seekStep = Duration(seconds: 10);
  static const _speeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];

  VideoPlayerController? _controller;
  Timer? _hideTimer;
  var _loading = true;
  var _showControls = true;
  var _fullScreen = false;
  var _speed = 1.0;
  String? _error;
  int _lastSavedMs = -1;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final uri = Uri.tryParse(widget.args.url.trim());
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      setState(() {
        _loading = false;
        _error = 'Invalid video link';
      });
      return;
    }

    final controller = VideoPlayerController.networkUrl(uri);
    _controller = controller;
    try {
      await controller.initialize();
      if (!mounted) return;
      controller.addListener(_onTick);
      final start = widget.args.startAt;
      if (start != null &&
          start > Duration.zero &&
          start < controller.value.duration) {
        await controller.seekTo(start);
      }
      _remember(force: true);
      await controller.play();
      setState(() => _loading = false);
      _scheduleHide();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Could not play this video';
      });
    }
  }

  void _onTick() {
    final value = _controller?.value;
    if (value == null || !mounted) return;
    if (value.hasError && _error == null) {
      setState(() => _error = 'Could not play this video');
      return;
    }
    _remember();
    setState(() {});
  }

  void _remember({bool force = false}) {
    final lesson = widget.args.progress;
    final value = _controller?.value;
    if (lesson == null || value == null || !value.isInitialized) return;
    final position = value.position.inMilliseconds;
    final duration = value.duration.inMilliseconds;
    if (duration <= 0) return;
    if (!force &&
        _lastSavedMs >= 0 &&
        (position - _lastSavedMs).abs() < 4000) {
      return;
    }
    _lastSavedMs = position;
    di<LearningProgressCubit>().save(
      lesson.copyWith(positionMs: position, durationMs: duration),
    );
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && (_controller?.value.isPlaying ?? false)) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls) _scheduleHide();
  }

  void _togglePlay() {
    final controller = _controller;
    if (controller == null) return;
    final value = controller.value;
    if (value.isPlaying) {
      controller.pause();
      _hideTimer?.cancel();
    } else {
      if (value.position >= value.duration) {
        controller.seekTo(Duration.zero);
      }
      controller.play();
      _scheduleHide();
    }
  }

  void _seekBy(Duration offset) {
    final controller = _controller;
    if (controller == null) return;
    final value = controller.value;
    var target = value.position + offset;
    if (target < Duration.zero) target = Duration.zero;
    if (target > value.duration) target = value.duration;
    controller.seekTo(target);
    _scheduleHide();
  }

  Future<void> _toggleFullScreen() async {
    final next = !_fullScreen;
    setState(() => _fullScreen = next);
    if (next) {
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      await SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      await _restoreSystemUi();
    }
    _scheduleHide();
  }

  Future<void> _restoreSystemUi() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    await SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.portraitUp,
    ]);
  }

  void _close() {
    if (_fullScreen) {
      _toggleFullScreen();
    } else {
      context.pop();
    }
  }

  @override
  void dispose() {
    _remember(force: true);
    _hideTimer?.cancel();
    _controller
      ?..removeListener(_onTick)
      ..dispose();
    _restoreSystemUi();
    super.dispose();
  }

  void _openSpeedSheet() {
    final controller = _controller;
    if (controller == null) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.backgroundWhiteWidget,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 48.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.borderBrand,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Playback speed',
                style: AppTextStyles.s14w600.copyWith(
                  color: AppColors.textBlack,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 8.h),
              for (final speed in _speeds)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    speed == 1 ? 'Normal' : '${speed}x',
                    style: AppTextStyles.s14w600.copyWith(
                      color: speed == _speed
                          ? AppColors.primary
                          : AppColors.textBlack,
                    ),
                  ),
                  trailing: speed == _speed
                      ? const Icon(Icons.check_rounded, color: AppColors.primary)
                      : null,
                  onTap: () {
                    controller.setPlaybackSpeed(speed);
                    setState(() => _speed = speed);
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return PopScope(
      canPop: !_fullScreen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _fullScreen) _toggleFullScreen();
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundDarkPage,
        body: SafeArea(
          top: !_fullScreen,
          bottom: !_fullScreen,
          child: _error != null
              ? _Message(text: _error!, onBack: () => context.pop())
              : _loading || controller == null
              ? _LoadingPlayer(
                  title: widget.args.title,
                  subtitle: widget.args.subtitle,
                  speed: _speed,
                  isFullScreen: _fullScreen,
                  onBack: _close,
                  onSpeed: controller == null ? null : _openSpeedSheet,
                  onFullScreen: _toggleFullScreen,
                )
              : _buildPlayer(controller),
        ),
      ),
    );
  }

  Widget _buildPlayer(VideoPlayerController controller) {
    final value = controller.value;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _toggleControls,
      onDoubleTapDown: (details) {
        final half = MediaQuery.sizeOf(context).width / 2;
        _seekBy(details.localPosition.dx < half ? -_seekStep : _seekStep);
      },
      onDoubleTap: () {},
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: AspectRatio(
              aspectRatio: value.aspectRatio == 0 ? 16 / 9 : value.aspectRatio,
              child: VideoPlayer(controller),
            ),
          ),
          if (value.isBuffering)
            const Center(
              child: SizedBox(
                width: 36,
                height: 36,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.primary,
                ),
              ),
            ),
          AnimatedOpacity(
            opacity: _showControls ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: IgnorePointer(
              ignoring: !_showControls,
              child: _Controls(
                controller: controller,
                title: widget.args.title,
                subtitle: widget.args.subtitle,
                speed: _speed,
                isFullScreen: _fullScreen,
                onBack: _close,
                onTogglePlay: _togglePlay,
                onRewind: () => _seekBy(-_seekStep),
                onForward: () => _seekBy(_seekStep),
                onSpeed: _openSpeedSheet,
                onFullScreen: _toggleFullScreen,
                onInteraction: _scheduleHide,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingPlayer extends StatelessWidget {
  const _LoadingPlayer({
    required this.title,
    required this.subtitle,
    required this.speed,
    required this.isFullScreen,
    required this.onBack,
    required this.onSpeed,
    required this.onFullScreen,
  });

  final String title;
  final String? subtitle;
  final double speed;
  final bool isFullScreen;
  final VoidCallback onBack;
  final VoidCallback? onSpeed;
  final VoidCallback onFullScreen;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.backgroundDarkPage,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundDarkPage.withValues(alpha: 0.75),
              Colors.transparent,
              Colors.transparent,
              AppColors.backgroundDarkPage.withValues(alpha: 0.85),
            ],
            stops: const [0, 0.25, 0.65, 1],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: onBack,
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.textWhite,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.s14w600.copyWith(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (subtitle?.trim().isNotEmpty == true)
                          Text(
                            subtitle!.trim(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.s12w400.copyWith(
                              color: AppColors.textWhite.withValues(alpha: 0.75),
                            ),
                          ),
                      ],
                    ),
                  ),
                  _SpeedChip(speed: speed, onTap: onSpeed ?? () {}),
                  SizedBox(width: 8.w),
                ],
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _RoundButton(
                  icon: Icons.replay_10_rounded,
                  size: 48,
                  onTap: () {},
                ),
                SizedBox(width: 28.w),
                const SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(width: 28.w),
                _RoundButton(
                  icon: Icons.forward_10_rounded,
                  size: 48,
                  onTap: () {},
                ),
              ],
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 8.w, 8.h),
              child: Row(
                children: [
                  Text(
                    '00:00',
                    style: AppTextStyles.s12w400.copyWith(
                      color: AppColors.textWhite,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Container(
                      height: 3.5,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    '00:00',
                    style: AppTextStyles.s12w400.copyWith(
                      color: AppColors.textWhite.withValues(alpha: 0.8),
                    ),
                  ),
                  IconButton(
                    onPressed: onFullScreen,
                    icon: Icon(
                      isFullScreen
                          ? Icons.fullscreen_exit_rounded
                          : Icons.fullscreen_rounded,
                      color: AppColors.textWhite,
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
}

class _Controls extends StatelessWidget {
  const _Controls({
    required this.controller,
    required this.title,
    required this.subtitle,
    required this.speed,
    required this.isFullScreen,
    required this.onBack,
    required this.onTogglePlay,
    required this.onRewind,
    required this.onForward,
    required this.onSpeed,
    required this.onFullScreen,
    required this.onInteraction,
  });

  final VideoPlayerController controller;
  final String title;
  final String? subtitle;
  final double speed;
  final bool isFullScreen;
  final VoidCallback onBack;
  final VoidCallback onTogglePlay;
  final VoidCallback onRewind;
  final VoidCallback onForward;
  final VoidCallback onSpeed;
  final VoidCallback onFullScreen;
  final VoidCallback onInteraction;

  @override
  Widget build(BuildContext context) {
    final value = controller.value;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundDarkPage.withValues(alpha: 0.75),
            Colors.transparent,
            Colors.transparent,
            AppColors.backgroundDarkPage.withValues(alpha: 0.85),
          ],
          stops: const [0, 0.25, 0.65, 1],
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: onBack,
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: AppColors.textWhite,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.s14w600.copyWith(
                          color: AppColors.textWhite,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (subtitle?.trim().isNotEmpty == true)
                        Text(
                          subtitle!.trim(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.s12w400.copyWith(
                            color: AppColors.textWhite.withValues(alpha: 0.75),
                          ),
                        ),
                    ],
                  ),
                ),
                _SpeedChip(speed: speed, onTap: onSpeed),
                SizedBox(width: 8.w),
              ],
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _RoundButton(
                icon: Icons.replay_10_rounded,
                size: 48,
                onTap: onRewind,
              ),
              SizedBox(width: 28.w),
              _RoundButton(
                icon: value.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                size: 68,
                filled: true,
                onTap: onTogglePlay,
              ),
              SizedBox(width: 28.w),
              _RoundButton(
                icon: Icons.forward_10_rounded,
                size: 48,
                onTap: onForward,
              ),
            ],
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 8.w, 8.h),
            child: Row(
              children: [
                Text(
                  _format(value.position),
                  style: AppTextStyles.s12w400.copyWith(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _ProgressBar(
                    controller: controller,
                    onInteraction: onInteraction,
                  ),
                ),
                SizedBox(width: 10.w),
                Text(
                  _format(value.duration),
                  style: AppTextStyles.s12w400.copyWith(
                    color: AppColors.textWhite.withValues(alpha: 0.8),
                  ),
                ),
                IconButton(
                  onPressed: onFullScreen,
                  icon: Icon(
                    isFullScreen
                        ? Icons.fullscreen_exit_rounded
                        : Icons.fullscreen_rounded,
                    color: AppColors.textWhite,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = d.inHours;
    final m = d.inMinutes % 60;
    final s = d.inSeconds % 60;
    return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
  }
}

class _ProgressBar extends StatefulWidget {
  const _ProgressBar({required this.controller, required this.onInteraction});

  final VideoPlayerController controller;
  final VoidCallback onInteraction;

  @override
  State<_ProgressBar> createState() => _ProgressBarState();
}

class _ProgressBarState extends State<_ProgressBar> {
  double? _dragValue;

  @override
  Widget build(BuildContext context) {
    final value = widget.controller.value;
    final totalMs = value.duration.inMilliseconds;
    final positionMs = value.position.inMilliseconds;
    final buffered = value.buffered.isEmpty
        ? 0
        : value.buffered.last.end.inMilliseconds;

    final progress = totalMs <= 0 ? 0.0 : (positionMs / totalMs).clamp(0.0, 1.0);
    final bufferedProgress = totalMs <= 0
        ? 0.0
        : (buffered / totalMs).clamp(0.0, 1.0);

    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 3.5,
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: Colors.white24,
        secondaryActiveTrackColor: AppColors.secondary.withValues(alpha: 0.6),
        thumbColor: AppColors.primary,
        overlayColor: AppColors.primary.withValues(alpha: 0.2),
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
      ),
      child: Slider(
        value: _dragValue ?? progress,
        secondaryTrackValue: bufferedProgress,
        onChangeStart: (v) {
          setState(() => _dragValue = v);
          widget.onInteraction();
        },
        onChanged: (v) => setState(() => _dragValue = v),
        onChangeEnd: (v) {
          widget.controller.seekTo(
            Duration(milliseconds: (v * totalMs).round()),
          );
          setState(() => _dragValue = null);
          widget.onInteraction();
        },
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.size,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final double size;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: filled
          ? AppColors.primary
          : AppColors.backgroundDarkPage.withValues(alpha: 0.45),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size.r,
          height: size.r,
          child: Icon(icon, color: AppColors.textWhite, size: (size * 0.55).r),
        ),
      ),
    );
  }
}

class _SpeedChip extends StatelessWidget {
  const _SpeedChip({required this.speed, required this.onTap});

  final double speed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(20.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(20.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.speed_rounded, size: 16.sp, color: AppColors.textWhite),
              SizedBox(width: 4.w),
              Text(
                speed == 1 ? '1x' : '${speed}x',
                style: AppTextStyles.s12w400.copyWith(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, required this.onBack});

  final String text;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: AppColors.primary,
              size: 40,
            ),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.s14w600.copyWith(color: AppColors.textWhite),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: onBack,
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
