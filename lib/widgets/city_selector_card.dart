import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/mock_data.dart';
import '../models/weather_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass_card.dart';

class CitySelectorCard extends StatelessWidget {
  final CityWeather selected;
  final ValueChanged<CityWeather> onChanged;
  final VoidCallback onGetWeather;

  const CitySelectorCard({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.onGetWeather,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard.light(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.public_rounded,
                  color: AppColors.textDark, size: 28),
              const SizedBox(width: 12),
              Text('Weather by City', style: AppTheme.cardTitleDark),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0x33143F8C)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: selected.city,
                icon: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textDark),
                dropdownColor: Colors.white,
                borderRadius: BorderRadius.circular(14),
                items: [
                  for (final c in MockData.cities)
                    DropdownMenuItem(
                      value: c.city,
                      child: Row(
                        children: [
                          Text(c.flag, style: const TextStyle(fontSize: 22)),
                          const SizedBox(width: 12),
                          Text(
                            c.city,
                            style: GoogleFonts.poppins(
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
                onChanged: (name) {
                  if (name == null) return;
                  onChanged(MockData.cities.firstWhere((c) => c.city == name));
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onGetWeather,
              icon: const Icon(Icons.search_rounded, size: 24),
              label: const Text('Get Weather'),
            ),
          ),
        ],
      ),
    );
  }
}
