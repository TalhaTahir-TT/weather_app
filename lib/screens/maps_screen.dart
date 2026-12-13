import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/mock_data.dart';
import '../data/weather_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/weather_icon.dart';

class MapsScreen extends StatelessWidget {
  final WeatherController controller;
  final VoidCallback onCityTap;

  const MapsScreen({
    super.key,
    required this.controller,
    required this.onCityTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final width = MediaQuery.sizeOf(context).width;
        final cols = width >= 1100 ? 3 : (width >= 700 ? 2 : 1);

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on_rounded,
                      color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Text('Cities Map',
                      style: AppTheme.cityTitle.copyWith(fontSize: 28)),
                ],
              ),
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, constraints) {
                  const gap = 16.0;
                  final itemW =
                      (constraints.maxWidth - gap * (cols - 1)) / cols;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final c in MockData.cities)
                        SizedBox(
                          width: itemW,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(24),
                            onTap: () {
                              controller.select(c);
                              onCityTap();
                            },
                            child: GlassCard.light(
                              padding: const EdgeInsets.all(18),
                              child: Row(
                                children: [
                                  WeatherIcon(condition: c.condition, size: 60),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${c.flag}  ${c.city}',
                                          style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textDark,
                                          ),
                                        ),
                                        Text(
                                          '${c.lat.toStringAsFixed(2)}°N, '
                                          '${c.lon.toStringAsFixed(2)}°E',
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            color: AppColors.textDarkMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${controller.displayTemp(c.temp)}${controller.unitLabel}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
