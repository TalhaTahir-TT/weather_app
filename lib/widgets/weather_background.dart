import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Sky gradient + mountains + lake + treeline, drawn with CustomPainter.
///
/// To use a real photo instead, replace the body of [build] with:
///   Image.asset('assets/images/bg.jpg', fit: BoxFit.cover)
/// and declare the asset in pubspec.yaml.
class WeatherBackground extends StatelessWidget {
  final Widget child;

  const WeatherBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: AppColors.sky,
            ),
          ),
        ),
        const CustomPaint(painter: _LandscapePainter()),
        child,
      ],
    );
  }
}

class _LandscapePainter extends CustomPainter {
  const _LandscapePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final horizon = h * 0.58;

    // Soft clouds
    final cloud = Paint()..color = Colors.white.withValues(alpha: 0.35);
    for (final c in [
      Offset(w * 0.08, h * 0.12),
      Offset(w * 0.55, h * 0.08),
      Offset(w * 0.88, h * 0.16),
    ]) {
      canvas.drawOval(
          Rect.fromCenter(center: c, width: w * 0.14, height: h * 0.05), cloud);
      canvas.drawOval(
          Rect.fromCenter(
              center: c.translate(w * 0.03, -h * 0.015),
              width: w * 0.09,
              height: h * 0.05),
          cloud);
    }

    // Far mountains
    final far = Path()
      ..moveTo(0, horizon)
      ..lineTo(w * 0.12, horizon - h * 0.10)
      ..lineTo(w * 0.25, horizon - h * 0.04)
      ..lineTo(w * 0.40, horizon - h * 0.17)
      ..lineTo(w * 0.55, horizon - h * 0.08)
      ..lineTo(w * 0.72, horizon - h * 0.20)
      ..lineTo(w * 0.88, horizon - h * 0.09)
      ..lineTo(w, horizon - h * 0.14)
      ..lineTo(w, horizon)
      ..close();
    canvas.drawPath(far, Paint()..color = AppColors.mountainLight);

    // Near mountains
    final near = Path()
      ..moveTo(0, horizon)
      ..lineTo(w * 0.18, horizon - h * 0.05)
      ..lineTo(w * 0.34, horizon - h * 0.12)
      ..lineTo(w * 0.50, horizon - h * 0.03)
      ..lineTo(w * 0.66, horizon - h * 0.13)
      ..lineTo(w * 0.82, horizon - h * 0.04)
      ..lineTo(w, horizon - h * 0.08)
      ..lineTo(w, horizon)
      ..close();
    canvas.drawPath(near, Paint()..color = AppColors.mountain);

    // Lake
    final lake = Rect.fromLTWH(0, horizon, w, h - horizon);
    canvas.drawRect(
      lake,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.water, Color(0xFF5BA8F0)],
        ).createShader(lake),
    );

    // Treeline (zig-zag)
    final trees = Path()..moveTo(0, horizon + 4);
    const count = 90;
    for (var i = 0; i <= count; i++) {
      final x = w * i / count;
      final up = i.isEven ? 0.0 : h * 0.025;
      trees.lineTo(x, horizon - up);
    }
    trees
      ..lineTo(w, horizon + 4)
      ..close();
    canvas.drawPath(trees, Paint()..color = AppColors.forest);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
