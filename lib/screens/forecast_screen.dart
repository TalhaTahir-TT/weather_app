import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/weather_controller.dart';
import '../models/weather_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/footer_bar.dart';
import '../widgets/glass_card.dart';
import '../widgets/weather_icon.dart';

const _weekdays = [
  'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'
];
const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
];

class ForecastScreen extends StatelessWidget {
  final WeatherController controller;
  const ForecastScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final w = controller.current;
        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_month_rounded,
                      color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      '5-Day Forecast  •  ${w.city}',
                      style: AppTheme.cityTitle.copyWith(fontSize: 28),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              for (final d in w.forecast) ...[
                _DayRow(day: d, controller: controller),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 10),
              FooterBar(compact: MediaQuery.sizeOf(context).width < 1100),
            ],
          ),
        );
      },
    );
  }
}

class _DayRow extends StatelessWidget {
  final DailyForecast day;
  final WeatherController controller;
  const _DayRow({required this.day, required this.controller});

  @override
  Widget build(BuildContext context) {
    final d = day.date;
    final hi = controller.displayTemp(day.high);
    final lo = controller.displayTemp(day.low);

    return GlassCard.light(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      child: Row(
        children: [
          WeatherIcon(condition: day.condition, size: 64),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _weekdays[d.weekday - 1],
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  '${_months[d.month - 1]} ${d.day}  •  ${day.condition.label}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.textDarkMuted,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_upward_rounded, color: AppColors.hot),
          Text('$hi${controller.unitLabel}',
              style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark)),
          const SizedBox(width: 14),
          const Icon(Icons.arrow_downward_rounded, color: AppColors.cold),
          Text('$lo${controller.unitLabel}',
              style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark)),
        ],
      ),
    );
  }
}
