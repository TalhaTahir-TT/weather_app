import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/mock_data.dart';
import '../data/weather_controller.dart';
import '../models/weather_model.dart';
import '../theme/app_colors.dart';
import '../widgets/city_selector_card.dart';
import '../widgets/current_weather.dart';
import '../widgets/footer_bar.dart';
import '../widgets/forecast_card.dart';
import '../widgets/hourly_forecast_card.dart';
import '../widgets/weather_details_card.dart';

class HomeScreen extends StatelessWidget {
  final WeatherController controller;
  final VoidCallback onViewMore;

  const HomeScreen({
    super.key,
    required this.controller,
    required this.onViewMore,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final w = controller.current;
        final width = MediaQuery.sizeOf(context).width;
        final wide = width >= 1100;
        final compact = width < 700;

        final quickCities = MockData.cities.map((c) => c.city).toList();

        final citySelector = CitySelectorCard(
          selected: controller.pending,
          onChanged: controller.setPending,
          onGetWeather: controller.applyPending,
        );
        final forecast = ForecastCard(
          forecast: w.forecast,
          controller: controller,
          onViewMore: onViewMore,
          scrollable: !wide,
        );
        final hourly = w.hourlyForecast.isNotEmpty
            ? w.hourlyForecast
            : _generateDefaultHourly(w);
        final hourlyCard = HourlyForecastCard(
          hourly: hourly,
          controller: controller,
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick City Selector Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Text(
                      'Quick Pick: ',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(width: 8),
                    for (final name in quickCities) ...[
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            name,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: w.city == name
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: w.city == name
                                  ? Colors.white
                                  : AppColors.textDark,
                            ),
                          ),
                          selected: w.city == name,
                          selectedColor: AppColors.primary,
                          backgroundColor: Colors.white.withValues(alpha: 0.85),
                          onSelected: (_) {
                            final city = MockData.cities
                                .firstWhere((c) => c.city == name);
                            controller.select(city);
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: CurrentWeather(
                        weather: w,
                        controller: controller,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 32),
                        child: WeatherDetailsCard(
                          weather: w,
                          controller: controller,
                        ),
                      ),
                    ),
                  ],
                )
              else ...[
                CurrentWeather(
                  weather: w,
                  controller: controller,
                  compact: compact,
                ),
                const SizedBox(height: 18),
                WeatherDetailsCard(
                  weather: w,
                  controller: controller,
                  compact: compact,
                ),
              ],
              SizedBox(height: wide ? 26 : 18),

              // Full-width Hourly Forecast Card
              hourlyCard,

              SizedBox(height: wide ? 26 : 18),
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 7, child: forecast),
                    const SizedBox(width: 24),
                    Expanded(flex: 3, child: citySelector),
                  ],
                )
              else ...[
                forecast,
                const SizedBox(height: 18),
                citySelector,
              ],
              const SizedBox(height: 22),
              FooterBar(compact: !wide),
            ],
          ),
        );
      },
    );
  }

  List<HourlyForecast> _generateDefaultHourly(CityWeather w) {
    final now = DateTime.now();
    return List.generate(16, (i) {
      final hour = (now.hour + i) % 24;
      final h12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
      final ampm = hour >= 12 ? 'PM' : 'AM';
      final timeLabel = '$h12:00 $ampm';
      final offset = (i % 3 == 0) ? 1 : (i % 2 == 0 ? 0 : -1);
      return HourlyForecast(
        time: timeLabel,
        condition: w.condition,
        temp: w.temp + offset,
      );
    });
  }
}
