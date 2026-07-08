import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// Circular "MP"-style monogram used as the avatar placeholder.
class Monogram extends StatelessWidget {
  const Monogram({super.key, this.letters = 'MP', this.size = 52});

  final String letters;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.navy,
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.7),
          width: 1.5,
        ),
      ),
      child: Text(
        letters,
        style: TextStyle(
          color: AppColors.gold,
          fontSize: size * 0.32,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
