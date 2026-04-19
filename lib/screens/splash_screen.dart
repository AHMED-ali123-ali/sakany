import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _startAnimation = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _startAnimation = true;
        });
      }
    });

    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) =>  OnboardingScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF0F766E);
    const Color accentColor = Color(0xFFF59E0B);

    return Scaffold(
      backgroundColor: primaryColor,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedAnimatedOffset(
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOutCubic,
                  offset: _startAnimation ? Offset.zero : const Offset(0, -0.5),
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 1000),
                    opacity: _startAnimation ? 1.0 : 0.0,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset(
                        'images/img_3.png',
                        height: 220,
                        width: 320,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 220,
                          width: 320,
                          color: Colors.white10,
                          child: const Icon(Icons.image, size: 80, color: Colors.white24),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedAnimatedOffset(
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOutCubic,
                  offset: _startAnimation ? Offset.zero : const Offset(0, 0.5),
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 1000),
                    opacity: _startAnimation ? 1.0 : 0.0,
                    child: Column(
                      children: [
                        const Text(
                          'ابدأ حياة جامعية أسهل',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 17),
                        Container(
                          height: 5,
                          width: 160,
                          decoration: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // منطقة التحميل في الأسفل
          Positioned(
            bottom: 70,
            left: 0,
            right: 0,
            child: Column(
              children: [
                const CircularProgressIndicator(
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 3,
                ),
                const SizedBox(height: 15),
                const Text(
                  '...جاري التحميل',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight:FontWeight.bold
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ويدجت مساعدة لعمل الإزاحة بسهولة
class AnimatedAnimatedOffset extends StatelessWidget {
  final Widget child;
  final Offset offset;
  final Duration duration;
  final Curve curve;

  const AnimatedAnimatedOffset({
    super.key,
    required this.child,
    required this.offset,
    required this.duration,
    this.curve = Curves.linear,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSlide(
      offset: offset,
      duration: duration,
      curve: curve,
      child: child,
    );
  }
}