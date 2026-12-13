import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/weather_controller.dart';
import '../models/weather_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'weather_icon.dart';

/// Left block: city, live badge, ticking date/time clock, big icon, temperature, condition, hi/lo.
class CurrentWeather extends StatelessWidget {
  final CityWeather weather;
  final WeatherController controller;
  final bool compact;

  const CurrentWeather({
    super.key,
    required this.weather,
    required this.controller,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final tempStyle = AppTheme.bigTemp.copyWith(fontSize: compact ? 84 : 110);

    final displayTemp = controller.displayTemp(weather.temp);
    final displayHigh = controller.displayTemp(weather.high);
    final displayLow = controller.displayTemp(weather.low);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.location_on_rounded,
                color: Color(0xFFBBD7FF), size: 34),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                weather.title,
                style: AppTheme.cityTitle.copyWith(fontSize: compact ? 26 : 34),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: controller.isLive
                    ? const Color(0x3300FF88)
                    : Colors.white24,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: controller.isLive
                      ? const Color(0xFF00FF88)
                      : Colors.white38,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.sensors_rounded,
                    color: controller.isLive
                        ? const Color(0xFF00FF88)
                        : Colors.white,
                    size: 14,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    controller.isLive ? 'Live API' : 'Cached',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // Ticking Live Date & Time Clock Widget
        const Padding(
          padding: EdgeInsets.only(left: 46, top: 4),
          child: _LiveClockText(),
        ),

        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WeatherIcon(
              condition: weather.condition,
              size: compact ? 120 : 180,
            ),
            const SizedBox(width: 20),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('$displayTemp', style: tempStyle),
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          controller.unitLabel,
                          style: GoogleFonts.poppins(
                            fontSize: compact ? 28 : 40,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    weather.condition.label,
                    style: AppTheme.condition
                        .copyWith(fontSize: compact ? 20 : 24),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.arrow_upward_rounded,
                          color: AppColors.hot, size: 24),
                      Text('$displayHigh${controller.unitLabel}', style: _hiLo()),
                      Container(
                        width: 2,
                        height: 22,
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        color: Colors.white54,
                      ),
                      const Icon(Icons.arrow_downward_rounded,
                          color: AppColors.cold, size: 24),
                      Text('$displayLow${controller.unitLabel}', style: _hiLo()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  TextStyle _hiLo() => GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );
}

/// Statefully ticks the time live every second!
class _LiveClockText extends StatefulWidget {
  const _LiveClockText();

  @override
  State<_LiveClockText> createState() => _LiveClockTextState();
}

class _LiveClockTextState extends State<_LiveClockText> {
  late Timer _timer;
  late DateTime _now;

  static const _days = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'
  ];
  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dayName = _days[_now.weekday - 1];
    final monthName = _months[_now.month - 1];
    final h12 = _now.hour % 12 == 0 ? 12 : _now.hour % 12;
    final mm = _now.minute.toString().padLeft(2, '0');
    final ss = _now.second.toString().padLeft(2, '0');
    final ampm = _now.hour >= 12 ? 'PM' : 'AM';

    return Text(
      '$dayName, ${_now.day} $monthName ${_now.year}  •  $h12:$mm:$ss $ampm',
      style: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        letterSpacing: 0.3,
      ),
    );
  }
}
