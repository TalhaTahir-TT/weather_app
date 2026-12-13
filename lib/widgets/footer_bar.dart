import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class FooterBar extends StatelessWidget {
  final bool compact;
  const FooterBar({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final tagline = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.favorite_rounded, color: Colors.white, size: 24),
        const SizedBox(width: 10),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
            children: const [
              TextSpan(text: 'Stay Updated with '),
              TextSpan(
                text: 'WeatherWeb',
                style: TextStyle(
                    color: AppColors.accent, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );

    final perks = Text(
      'Live Weather   •   Accurate Forecast   •   Better Planning',
      style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textMuted),
      textAlign: TextAlign.center,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 16 : 28,
        vertical: compact ? 14 : 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.bar,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.barBorder),
      ),
      child: compact
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                tagline,
                const SizedBox(height: 8),
                perks,
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                tagline,
                Container(
                  width: 2,
                  height: 30,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  color: Colors.white54,
                ),
                perks,
              ],
            ),
    );
  }
}
