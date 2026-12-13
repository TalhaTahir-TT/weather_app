import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/weather_controller.dart';
import '../models/weather_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass_card.dart';
import 'weather_icon.dart';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
];

class ForecastCard extends StatelessWidget {
  final List<DailyForecast> forecast;
  final WeatherController controller;
  final VoidCallback? onViewMore;
  final bool scrollable;

  const ForecastCard({
    super.key,
    required this.forecast,
    required this.controller,
    this.onViewMore,
    this.scrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    final days = <Widget>[];
    for (var i = 0; i < forecast.length; i++) {
      if (i > 0) {
        days.add(Container(
          width: 1,
          height: 150,
          color: const Color(0x33143F8C),
        ));
      }
      final tile = ForecastDayTile(day: forecast[i], controller: controller);
      days.add(scrollable
          ? SizedBox(width: 110, child: tile)
          : Expanded(child: tile));
    }

    return GlassCard.light(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_month_rounded,
                  color: AppColors.textDark, size: 26),
              const SizedBox(width: 12),
              Text('5-Day Forecast', style: AppTheme.cardTitleDark),
              const Spacer(),
              if (onViewMore != null)
                InkWell(
                  onTap: onViewMore,
                  child: Row(
                    children: [
                      Text(
                        'View More',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded,
                          color: AppColors.primary, size: 20),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          if (scrollable)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: days),
            )
          else
            Row(children: days),
        ],
      ),
    );
  }
}

class ForecastDayTile extends StatelessWidget {
  final DailyForecast day;
  final WeatherController controller;
  const ForecastDayTile({super.key, required this.day, required this.controller});

  @override
  Widget build(BuildContext context) {
    final d = day.date;
    final hi = controller.displayTemp(day.high);
    final lo = controller.displayTemp(day.low);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _weekdays[d.weekday - 1],
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        Text(
          '${_months[d.month - 1]} ${d.day}',
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: AppColors.textDarkMuted,
          ),
        ),
        const SizedBox(height: 12),
        WeatherIcon(condition: day.condition, size: 62),
        const SizedBox(height: 14),
        Text(
          '$hi° / $lo°',
          style: GoogleFonts.poppins(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }
}
