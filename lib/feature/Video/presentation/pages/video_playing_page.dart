import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
import 'package:video_player/video_player.dart';

class VideoPlayArgs {
  const VideoPlayArgs({
    required this.title,
    required this.url,
    this.subtitle,
  });

  final String title;
  final String url;
  final String? subtitle;
}

class VideoPlayingPage extends StatefulWidget {
  const VideoPlayingPage({super.key, required this.args});

  final VideoPlayArgs args;

  @override
  State<VideoPlayingPage> createState() => _VideoPlayingPageState();
}

class _VideoPlayingPageState extends State<VideoPlayingPage> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  var _loading = true;
  String? _error;
  var _speed = 1.0;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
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
    _videoController = controller;
    try {
      await controller.initialize();
      if (!mounted) return;
      _chewieController = ChewieController(
        videoPlayerController: controller,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        
        // showOptions: false,
        materialProgressColors: ChewieProgressColors(
          playedColor: AppColors.primary,
          handleColor: AppColors.primary,
          bufferedColor: AppColors.secondary,
          backgroundColor: Colors.white24,
        ),
        errorBuilder: (_, message) => Center(
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.s12w400.copyWith(color: AppColors.textWhite),
          ),
        ),
      );
      setState(() => _loading = false);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Could not play this video';
      });
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController?.dispose();
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.portraitUp,
    ]);
    super.dispose();
  }

  void _openSpeedSheet() {
    final controller = _videoController;
    if (controller == null) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.backgroundWhiteWidget,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        const speeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];
        return SafeArea(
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
                for (final speed in speeds)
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
                      Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final chewie = _chewieController;
    return Scaffold(
      backgroundColor: AppColors.backgroundDarkPage,
      body: _error != null
          ? _Message(
              text: _error!,
              onBack: () => context.pop(),
            )
          : _loading || chewie == null
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : Stack(
              children: [
                Center(child: Chewie(controller: chewie)),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Container(
                      color: AppColors.backgroundDarkPage.withValues(alpha: 0.45),
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (chewie.isFullScreen) {
                                chewie.exitFullScreen();
                              } else {
                                context.pop();
                              }
                            },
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
                                  widget.args.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.s14w600.copyWith(
                                    color: AppColors.textWhite,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (widget.args.subtitle?.trim().isNotEmpty ==
                                    true)
                                  Text(
                                    widget.args.subtitle!.trim(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.s12w400.copyWith(
                                      color: AppColors.textWhite.withValues(
                                        alpha: 0.75,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: _openSpeedSheet,
                            icon: const Icon(
                              Icons.speed_rounded,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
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
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.s14w600.copyWith(color: AppColors.textWhite),
            ),
            const SizedBox(height: 12),
            TextButton(onPressed: onBack, child: const Text('Back')),
          ],
        ),
      ),
    );
  }
}
