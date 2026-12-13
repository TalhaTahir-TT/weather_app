import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/footer_bar.dart';
import '../widgets/glass_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 1100;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_rounded, color: Colors.white, size: 32),
              const SizedBox(width: 12),
              Text('About WeatherWeb',
                  style: AppTheme.cityTitle.copyWith(fontSize: 28)),
            ],
          ),
          const SizedBox(height: 18),
          GlassCard.light(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Live weather, accurate forecasts, better planning.',
                  style: AppTheme.cardTitleDark.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 12),
                Text(
                  'WeatherWeb gives you current conditions, a 5-day outlook '
                  'and quick city-to-city comparison in a clean, glass-style '
                  'interface. The data shown here is demo data - connect any '
                  'weather API to make it live.',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    height: 1.6,
                    color: AppColors.textDarkMuted,
                  ),
                ),
                const SizedBox(height: 20),
                const Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _Chip(Icons.bolt_rounded, 'Fast'),
                    _Chip(Icons.devices_rounded, 'Responsive'),
                    _Chip(Icons.palette_rounded, 'Glassmorphism UI'),
                    _Chip(Icons.cloud_done_rounded, 'API-ready'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FooterBar(compact: !wide),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Chip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(label,
              style: GoogleFonts.poppins(
                  color: Colors.white, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
