import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../theme/app_colors.dart';

/// Layered icon built from Material icons so no image assets are needed.
class WeatherIcon extends StatelessWidget {
  final WeatherCondition condition;
  final double size;

  const WeatherIcon({super.key, required this.condition, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: _build(),
    );
  }

  Widget _sun(double s) => Icon(
        Icons.wb_sunny_rounded,
        size: s,
        color: AppColors.sun,
        shadows: const [Shadow(color: Color(0x88FFB300), blurRadius: 18)],
      );

  Widget _cloud(double s, {Color color = Colors.white}) => Icon(
        Icons.cloud_rounded,
        size: s,
        color: color,
        shadows: const [Shadow(color: Color(0x33000000), blurRadius: 10)],
      );

  Widget _build() {
    switch (condition) {
      case WeatherCondition.sunny:
        return Center(child: _sun(size * 0.95));
      case WeatherCondition.partlyCloudy:
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(left: 0, top: 0, child: _sun(size * 0.72)),
            Positioned(right: 0, bottom: 0, child: _cloud(size * 0.85)),
          ],
        );
      case WeatherCondition.cloudy:
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: _cloud(size * 0.7, color: const Color(0xFFD5DEEA)),
            ),
            Positioned(right: 0, bottom: 0, child: _cloud(size * 0.85)),
          ],
        );
      case WeatherCondition.rainy:
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Center(child: _cloud(size * 0.85)),
            ),
            Positioned(
              left: size * 0.2,
              bottom: 0,
              child: Icon(Icons.water_drop_rounded,
                  size: size * 0.24, color: AppColors.cold),
            ),
            Positioned(
              left: size * 0.42,
              bottom: -size * 0.04,
              child: Icon(Icons.water_drop_rounded,
                  size: size * 0.24, color: AppColors.cold),
            ),
            Positioned(
              right: size * 0.2,
              bottom: 0,
              child: Icon(Icons.water_drop_rounded,
                  size: size * 0.24, color: AppColors.cold),
            ),
          ],
        );
      case WeatherCondition.stormy:
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Center(
                  child: _cloud(size * 0.85, color: const Color(0xFFB8C4D6))),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Center(
                child: Icon(Icons.bolt_rounded,
                    size: size * 0.45, color: AppColors.sun),
              ),
            ),
          ],
        );
    }
  }
}
