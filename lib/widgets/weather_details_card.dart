import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/weather_controller.dart';
import '../models/weather_model.dart';
import '../theme/app_colors.dart';
import 'glass_card.dart';

/// Right block: feels-like, humidity, wind, visibility, pressure, sunrise, sunset.
class WeatherDetailsCard extends StatelessWidget {
  final CityWeather weather;
  final WeatherController controller;
  final bool compact;

  const WeatherDetailsCard({
    super.key,
    required this.weather,
    required this.controller,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final feelsLikeStr = controller.formatTemp(weather.feelsLike);
    final top = [
      _Stat(Icons.thermostat_rounded, 'Feels Like', feelsLikeStr),
      _Stat(Icons.water_drop_outlined, 'Humidity', '${weather.humidity}%'),
      _Stat(Icons.air_rounded, 'Wind', '${weather.windKmh} km/h'),
    ];
    final bottom = [
      _Stat(Icons.visibility_outlined, 'Visibility', '${weather.visibilityKm} km'),
      _Stat(Icons.speed_rounded, 'Pressure', '${weather.pressureHpa} hPa'),
      _Stat(Icons.wb_twilight_rounded, 'Sunrise', weather.sunrise, small: true),
      _Stat(Icons.nights_stay_outlined, 'Sunset', weather.sunset, small: true),
    ];

    if (compact) {
      return GlassCard(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          runSpacing: 18,
          spacing: 12,
          children: [
            for (final s in [...top, ...bottom])
              SizedBox(width: 150, child: _StatTile(stat: s)),
          ],
        ),
      );
    }

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IntrinsicHeight(child: _row(top)),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 18),
            child: Divider(height: 1),
          ),
          IntrinsicHeight(child: _row(bottom)),
        ],
      ),
    );
  }

  Widget _row(List<_Stat> stats) {
    final children = <Widget>[];
    for (var i = 0; i < stats.length; i++) {
      if (i > 0) {
        children.add(const VerticalDivider(width: 28, thickness: 1));
      }
      children.add(Expanded(child: _StatTile(stat: stats[i])));
    }
    return Row(children: children);
  }
}

class _Stat {
  final IconData icon;
  final String label;
  final String value;
  final bool small;
  const _Stat(this.icon, this.label, this.value, {this.small = false});
}

class _StatTile extends StatelessWidget {
  final _Stat stat;
  const _StatTile({required this.stat});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(stat.icon, color: Colors.white, size: 36),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                stat.label,
                style: GoogleFonts.poppins(
                  fontSize: stat.small ? 13 : 15,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                stat.value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: stat.small ? 16 : 21,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
