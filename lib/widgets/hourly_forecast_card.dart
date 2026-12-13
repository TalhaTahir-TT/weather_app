import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/weather_controller.dart';
import '../models/weather_model.dart';
import 'glass_card.dart';
import 'weather_icon.dart';

class HourlyForecastCard extends StatelessWidget {
  final List<HourlyForecast> hourly;
  final WeatherController controller;

  const HourlyForecastCard({
    super.key,
    required this.hourly,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.access_time_rounded,
                  color: Colors.white70, size: 22),
              const SizedBox(width: 8),
              Text(
                'Today\'s Hourly Forecast (1-Hour Interval)',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final item in hourly) ...[
                  _HourlyItemTile(
                    item: item,
                    controller: controller,
                  ),
                  const SizedBox(width: 14),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HourlyItemTile extends StatelessWidget {
  final HourlyForecast item;
  final WeatherController controller;

  const _HourlyItemTile({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.time,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          WeatherIcon(condition: item.condition, size: 42),
          const SizedBox(height: 8),
          Text(
            controller.formatTemp(item.temp),
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
