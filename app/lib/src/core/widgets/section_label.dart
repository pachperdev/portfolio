import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Uppercase eyebrow label used to introduce sections.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.6,
        color: AppColors.muted,
      ),
    );
  }
}
