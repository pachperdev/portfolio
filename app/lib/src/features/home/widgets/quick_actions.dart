import 'package:flutter/material.dart';

import '../../../core/i18n/app_scope.dart';
import '../../../core/theme/app_theme.dart';

/// Banking-app style circular shortcuts to the other tabs.
class QuickActions extends StatelessWidget {
  const QuickActions({super.key, required this.onNavigate});

  /// Called with a destination index to switch the active shell tab.
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    final actions = <({IconData icon, String label, int index})>[
      (
        icon: Icons.work_history_rounded,
        label: strings.tabExperience,
        index: 1,
      ),
      (icon: Icons.rocket_launch_rounded, label: strings.tabProjects, index: 2),
      (icon: Icons.bolt_rounded, label: strings.tabSkills, index: 3),
      (icon: Icons.key_rounded, label: strings.tabKeys, index: 4),
    ];
    return Row(
      children: [
        for (final action in actions)
          Expanded(
            child: _QuickAction(
              icon: action.icon,
              label: action.label,
              onTap: () => onNavigate(action.index),
            ),
          ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: AppColors.surface,
          shape: const CircleBorder(side: BorderSide(color: AppColors.line)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 56,
              height: 56,
              child: Icon(icon, color: AppColors.gold, size: 24),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
        ),
      ],
    );
  }
}
