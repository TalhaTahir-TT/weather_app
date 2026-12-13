import 'package:flutter/material.dart';

import '../data/weather_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/weather_background.dart';
import 'about_screen.dart';
import 'forecast_screen.dart';
import 'home_screen.dart';
import 'maps_screen.dart';

/// Hosts the background, top nav (desktop/tablet) or bottom nav (mobile),
/// and switches between the four screens.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final WeatherController _controller = WeatherController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _go(int i) => setState(() => _index = i);

  Future<void> _search(String q) async {
    final ok = await _controller.search(q);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? 'Showing weather for "$q"' : 'City "$q" not found'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
    if (ok) _go(0);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 900;

    final pages = <Widget>[
      HomeScreen(controller: _controller, onViewMore: () => _go(1)),
      ForecastScreen(controller: _controller),
      MapsScreen(controller: _controller, onCityTap: () => _go(0)),
      const AboutScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: WeatherBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              isMobile ? 12 : 24,
              isMobile ? 12 : 18,
              isMobile ? 12 : 24,
              0,
            ),
            child: Column(
              children: [
                ListenableBuilder(
                  listenable: _controller,
                  builder: (context, _) => TopNavBar(
                    currentIndex: _index,
                    onTap: _go,
                    onSearch: _search,
                    controller: _controller,
                    compact: isMobile,
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: KeyedSubtree(
                      key: ValueKey(_index),
                      child: pages[_index],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: isMobile
          ? NavigationBar(
              backgroundColor: AppColors.bar,
              indicatorColor: AppColors.primary,
              selectedIndex: _index,
              onDestinationSelected: _go,
              destinations: [
                for (final n in kNavItems)
                  NavigationDestination(
                    icon: Icon(n.icon, color: Colors.white70),
                    selectedIcon: Icon(n.icon, color: Colors.white),
                    label: n.label,
                  ),
              ],
            )
          : null,
    );
  }
}
