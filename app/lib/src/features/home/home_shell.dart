import 'package:flutter/material.dart';

import '../../core/i18n/app_scope.dart';
import '../../core/theme/app_theme.dart';
import '../experience/experience_screen.dart';
import '../keys/keys_screen.dart';
import '../projects/projects_screen.dart';
import '../skills/skills_screen.dart';
import 'home_screen.dart';

/// Root scaffold: bottom navigation over the five portfolio screens.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _goTo(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final screens = <Widget>[
      HomeScreen(onNavigate: _goTo),
      const ExperienceScreen(),
      const ProjectsScreen(),
      const SkillsScreen(),
      const KeysScreen(),
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: AnimatedSwitcher(
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) =>
              FadeTransition(opacity: animation, child: child),
          child: KeyedSubtree(
            key: ValueKey<int>(_index),
            child: screens[_index],
          ),
        ),
      ),
      // The surface-colored wrapper adds breathing room below the selected
      // item's pill (e.g. against the embed phone frame's bottom edge). The
      // NavigationBar still consumes the device bottom safe-area internally,
      // so this fixed inset composes with — never duplicates — that padding.
      bottomNavigationBar: Container(
        color: AppColors.surface,
        padding: const EdgeInsets.only(bottom: 8),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _goTo,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: strings.tabHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.work_outline_rounded),
              selectedIcon: const Icon(Icons.work_rounded),
              label: strings.tabExperience,
            ),
            NavigationDestination(
              icon: const Icon(Icons.rocket_launch_outlined),
              selectedIcon: const Icon(Icons.rocket_launch_rounded),
              label: strings.tabProjects,
            ),
            NavigationDestination(
              icon: const Icon(Icons.bolt_outlined),
              selectedIcon: const Icon(Icons.bolt_rounded),
              label: strings.tabSkills,
            ),
            NavigationDestination(
              icon: const Icon(Icons.key_outlined),
              selectedIcon: const Icon(Icons.key_rounded),
              label: strings.tabKeys,
            ),
          ],
        ),
      ),
    );
  }
}
