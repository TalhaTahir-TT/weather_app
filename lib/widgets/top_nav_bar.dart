import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/weather_controller.dart';
import '../theme/app_colors.dart';

class NavItemData {
  final String label;
  final IconData icon;
  const NavItemData(this.label, this.icon);
}

const List<NavItemData> kNavItems = [
  NavItemData('Home', Icons.home_rounded),
  NavItemData('Forecast', Icons.calendar_month_rounded),
  NavItemData('Maps', Icons.location_on_rounded),
  NavItemData('About', Icons.info_rounded),
];

class TopNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final ValueChanged<String> onSearch;
  final WeatherController controller;
  final bool compact;

  const TopNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onSearch,
    required this.controller,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 24),
      decoration: BoxDecoration(
        color: AppColors.bar,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.barBorder),
        boxShadow: const [
          BoxShadow(color: Color(0x33000000), blurRadius: 20, offset: Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          const _Logo(),
          if (!compact) ...[
            const Spacer(),
            for (var i = 0; i < kNavItems.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _NavButton(
                  data: kNavItems[i],
                  selected: i == currentIndex,
                  onTap: () => onTap(i),
                ),
              ),
            const Spacer(),
          ] else
            const Spacer(),

          // Unit Toggle Button (°C / °F)
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: controller.toggleUnit,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white24),
              ),
              child: Text(
                controller.unitLabel,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Refresh Button
          IconButton(
            tooltip: 'Refresh live weather',
            icon: controller.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.refresh_rounded, color: Colors.white, size: 24),
            onPressed: controller.isLoading ? null : controller.refresh,
          ),

          const SizedBox(width: 8),
          SizedBox(
            width: compact ? 140 : 250,
            child: _SearchField(onSubmitted: onSearch),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            'assets/images/logo.png',
            width: 38,
            height: 38,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.wb_sunny_rounded, color: AppColors.sun, size: 30),
                Padding(
                  padding: EdgeInsets.only(top: 12, left: 4),
                  child: Icon(Icons.cloud_rounded, color: Colors.white, size: 36),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            children: const [
              TextSpan(text: 'Weather'),
              TextSpan(text: 'Web', style: TextStyle(color: AppColors.accent)),
            ],
          ),
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  final NavItemData data;
  final bool selected;
  final VoidCallback onTap;

  const _NavButton({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(data.icon, color: Colors.white, size: 20),
            const SizedBox(width: 6),
            Text(
              data.label,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatefulWidget {
  final ValueChanged<String> onSubmitted;
  const _SearchField({required this.onSubmitted});

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0x33FFFFFF),
        borderRadius: BorderRadius.circular(22),
      ),
      child: TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
        cursorColor: Colors.white,
        onSubmitted: (v) {
          widget.onSubmitted(v);
          _controller.clear();
        },
        decoration: InputDecoration(
          hintText: 'Search city...',
          hintStyle: GoogleFonts.poppins(
            color: AppColors.textMuted,
            fontSize: 14,
          ),
          prefixIcon:
              const Icon(Icons.search_rounded, color: Colors.white, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}
