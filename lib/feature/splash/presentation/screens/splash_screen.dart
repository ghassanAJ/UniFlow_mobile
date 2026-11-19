import 'package:flutter/material.dart';
import 'package:uniflow/core/color/app_colors.dart';

/// شاشة تحميل تظهر أثناء قراءة الجلسة المحفوظة من التخزين.
/// واجهة فقط: لا فيها تنقل ولا Cubit، والاستدعاء كما هو: `const SplashScreen()`.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.appName = 'UniFlow'});

  final String appName;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _pulse;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _nameFade;
  late final Animation<Offset> _nameSlide;
  late final Animation<double> _bottomFade;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    Animation<double> step(double a, double b, [Curve c = Curves.easeOut]) =>
        CurvedAnimation(parent: _intro, curve: Interval(a, b, curve: c));

    _logoScale = Tween<double>(begin: 0.6, end: 1)
        .animate(step(0.0, 0.55, Curves.easeOutBack));
    _logoFade = step(0.0, 0.35);
    _nameFade = step(0.3, 0.7);
    _nameSlide = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(step(0.3, 0.7));
    _bottomFade = step(0.6, 1.0);
  }

  @override
  void dispose() {
    _intro.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(202, 255, 143, 102),
              AppColors.backgroundLittelOrange,
              AppColors.backgroundDisabled,
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -w * 0.25,
              right: -w * 0.25,
              child: _Blob(size: w * 0.75, alpha: 30),
            ),
            Positioned(
              bottom: -w * 0.3,
              left: -w * 0.3,
              child: _Blob(size: w * 0.85, alpha: 20),
            ),
            SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 5),
                  _buildLogo(),
                  const SizedBox(height: 22),
                  FadeTransition(
                    opacity: _nameFade,
                    child: SlideTransition(
                      position: _nameSlide,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            widget.appName,
                            style: const TextStyle(
                              fontSize: 36,
                              height: 1,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -.5,
                              color: AppColors.textDark,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 5, bottom: 6),
                            child: CircleAvatar(
                              radius: 4.5,
                              backgroundColor: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 4),
                  FadeTransition(
                    opacity: _bottomFade,
                    child: Column(
                      children: [
                        SizedBox(
                          width: 130,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              minHeight: 4,
                              backgroundColor:
                                  AppColors.primary.withAlpha(35),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.primary),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Preparing your learning space…',
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: .3,
                            color: AppColors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return FadeTransition(
      opacity: _logoFade,
      child: ScaleTransition(
        scale: _logoScale,
        child: SizedBox(
          width: 150,
          height: 150,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _pulse,
                builder: (_, __) {
                  final t = _pulse.value;
                  return Container(
                    width: 96 + 54 * t,
                    height: 96 + 54 * t,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary
                            .withAlpha(((1 - t) * 90).round()),
                        width: 2,
                      ),
                    ),
                  );
                },
              ),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, Color(0xFFFF8A5B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withAlpha(100),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: const Icon(Icons.school_outlined,
                    color: Colors.white, size: 48),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.alpha});

  final double size;
  final int alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withAlpha(alpha),
      ),
    );
  }
}