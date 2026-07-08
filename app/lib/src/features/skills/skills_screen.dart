import 'package:flutter/material.dart';

import '../../core/i18n/app_scope.dart';
import '../../core/models/profile.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/entrance.dart';
import '../../core/widgets/screen_header.dart';
import '../../core/widgets/section_label.dart';

/// Skills: animated core-stack indicators plus grouped chips.
class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Entrance(
          child: ScreenHeader(
            eyebrow: strings.skillsEyebrow,
            title: strings.skillsTitle,
          ),
        ),
        const SizedBox(height: 18),
        Entrance(delayMs: 60, child: SectionLabel(strings.coreStackTitle)),
        const SizedBox(height: 12),
        Entrance(
          delayMs: 90,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                for (final meter in ProfileData.meters) _MeterRow(meter: meter),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < ProfileData.skillGroups.length; i++) ...[
          const SizedBox(height: 14),
          Entrance(
            delayMs: 160 + i * 60,
            child: _SkillGroupSection(group: ProfileData.skillGroups[i]),
          ),
        ],
      ],
    );
  }
}

class _MeterRow extends StatelessWidget {
  const _MeterRow({required this.meter});

  final StackMeter meter;

  @override
  Widget build(BuildContext context) {
    final language = AppScope.of(context).language;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  meter.label,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  meter.detail.of(language),
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.muted,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // The fill animates its width on every frame for ~900ms on entrance.
          // A RepaintBoundary confines those repaints to the bar itself instead
          // of the whole meter card and the enclosing skills ListView.
          RepaintBoundary(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: SizedBox(
                height: 6,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(color: AppColors.surface2),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: meter.fill),
                      duration: reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 900),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: value,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.gold, AppColors.goldSoft],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillGroupSection extends StatelessWidget {
  const _SkillGroupSection({required this.group});

  final SkillGroup group;

  @override
  Widget build(BuildContext context) {
    final language = AppScope.of(context).language;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(group.title.of(language)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final item in group.items)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.line),
                ),
                child: Text(
                  item.of(language),
                  style: const TextStyle(fontSize: 12.5, color: AppColors.text),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
