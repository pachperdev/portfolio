import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/i18n/app_scope.dart';
import '../../core/models/profile.dart';
import '../../core/theme/app_theme.dart';
import '../../core/util/launcher.dart';
import '../../core/widgets/entrance.dart';
import '../../core/widgets/screen_header.dart';

/// Contact "Keys" screen — a Bre-B homage: each key connects to Mauricio.
class KeysScreen extends StatelessWidget {
  const KeysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Entrance(
          child: ScreenHeader(
            eyebrow: strings.keysEyebrow,
            title: strings.keysTitle,
          ),
        ),
        const SizedBox(height: 18),
        const Entrance(delayMs: 60, child: _IntroCard()),
        const SizedBox(height: 14),
        Entrance(
          delayMs: 120,
          child: Text(
            strings.keysHint,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppColors.muted),
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < ProfileData.contactKeys.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          Entrance(
            delayMs: 160 + i * 80,
            child: _KeyTile(contactKey: ProfileData.contactKeys[i]),
          ),
        ],
        const SizedBox(height: 22),
        Entrance(
          delayMs: 420,
          child: Center(
            child: Text(
              strings.brebFootnote,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11.5,
                color: AppColors.muted,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard();

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy, AppColors.surface],
        ),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gold.withValues(alpha: 0.15),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.45)),
            ),
            child: const Icon(
              Icons.key_rounded,
              color: AppColors.gold,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.keysIntroTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  strings.keysIntroBody,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.muted,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyTile extends StatelessWidget {
  const _KeyTile({required this.contactKey});

  final ContactKey contactKey;

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final language = scope.language;
    final strings = scope.strings;
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.line),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => openExternal(context, contactKey.url),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.12),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(contactKey.icon, color: AppColors.gold, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contactKey.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      contactKey.kind.of(language),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: strings.copyTooltip,
                icon: const Icon(
                  Icons.copy_rounded,
                  size: 18,
                  color: AppColors.muted,
                ),
                onPressed: () {
                  final messenger = ScaffoldMessenger.of(context);
                  Clipboard.setData(ClipboardData(text: contactKey.value));
                  messenger.showSnackBar(
                    SnackBar(content: Text(strings.keyCopied)),
                  );
                },
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: AppColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
