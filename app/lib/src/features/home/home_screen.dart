import 'package:flutter/material.dart';

import '../../core/i18n/app_scope.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/entrance.dart';
import '../../core/widgets/language_toggle.dart';
import '../../core/widgets/section_label.dart';
import 'widgets/account_card.dart';
import 'widgets/activity_feed.dart';
import 'widgets/quick_actions.dart';
import 'widgets/stats_row.dart';

/// Home: profile account card, stats, quick actions and activity feed.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  /// Called with a destination index to switch the active shell tab.
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Entrance(
          child: Row(
            children: [
              Expanded(child: SectionLabel(strings.homeEyebrow)),
              const LanguageToggle(),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Entrance(delayMs: 60, child: AccountCard()),
        const SizedBox(height: 14),
        const Entrance(delayMs: 120, child: StatsRow()),
        const SizedBox(height: 26),
        Entrance(delayMs: 180, child: SectionLabel(strings.quickActionsTitle)),
        const SizedBox(height: 14),
        Entrance(delayMs: 200, child: QuickActions(onNavigate: onNavigate)),
        const SizedBox(height: 26),
        Entrance(delayMs: 260, child: SectionLabel(strings.activityTitle)),
        const SizedBox(height: 12),
        const Entrance(delayMs: 280, child: ActivityFeed()),
        const SizedBox(height: 22),
        Entrance(
          delayMs: 340,
          child: Center(
            child: Text(
              strings.builtWith,
              style: const TextStyle(fontSize: 11.5, color: AppColors.muted),
            ),
          ),
        ),
      ],
    );
  }
}
