import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart'; // لعرض SVG
import 'package:flutter_screenutil/flutter_screenutil.dart'; // للـ responsive

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  late AnimationController _strokeController;
  late AnimationController _fillController;
  bool showFill = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Get.offNamed('/MainPage'); // يوديك للـ MainPage بعد الانترو
    });

    // أنيميشن رسم الخط
    _strokeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();

    // بعد ما يخلص الرسم يبدأ التعبئة
    _strokeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 300), () {
          setState(() {
            showFill = true;
          });
          _fillController.forward();
        });
      }
    });

    // أنيميشن التعبئة
    _fillController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _strokeController.dispose();
    _fillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // لازم ScreenUtilInit يتعمل في الـ main.dart
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 42, 60, 100),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // اللوجو مع أنيميشن
            SizedBox(
              width: 180.w,
              height: 180.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Stroke Animation
                  AnimatedBuilder(
                    animation: _strokeController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: LogoStrokePainter(_strokeController.value),
                        child: Container(),
                      );
                    },
                  ),
                  // Fill Animation (SVG)
                  AnimatedBuilder(
                    animation: _fillController,
                    builder: (context, child) {
                      return Opacity(
                        opacity: showFill ? _fillController.value : 0,
                        child: SvgPicture.asset(
                          "assets/images/logo.svg",
                          width: 140.w,
                          height: 140.w,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // اسم التطبيق
            FadeTransition(
              opacity: _fillController,
              child: Text(
                "Home Locator",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🎨 Painter مؤقت لرسم دائرة (لازم تستبدله بالـ Path الحقيقي من الـ SVG)
class LogoStrokePainter extends CustomPainter {
  final double progress;
  LogoStrokePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round;

    final path = Path();

    // مؤقت: دايرة فقط. هنستبدلها بالـ Path الخاص باللوجو
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.width / 2 - 10.w,
      ),
    );

    final metrics = path.computeMetrics();
    for (final metric in metrics) {
      final extractPath = metric.extractPath(0, metric.length * progress);
      canvas.drawPath(extractPath, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
