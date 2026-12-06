import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/global_widgets.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// Brand block at the top of the login screen: app tile, wordmark, heading and
/// a line of guidance. Purely presentational.
///
/// The tile is the launcher icon, so the screen opens on the mark the person
/// just tapped; the wordmark is the Nexton logo as the website shows it.
class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  /// The launcher icon: the blue double chevron on white.
  static const tileAsset = 'assets/images/next_on_launcher_icon2.png';

  /// The "NEXTON>" wordmark, drawn for a light background.
  static const wordmarkAsset = 'assets/images/nexton_logo.png';

  /// The ink of the wordmark.
  static const _brandNavy = Color(0xFF02122D);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.22),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              tileAsset,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ),
        ),
        heightBx(h: 20),
        Image.asset(wordmarkAsset, height: 26, semanticLabel: 'NEXTON'),
        heightBx(h: 24),
        customText(
          l10n.login,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: _brandNavy,
          alight: TextAlign.center,
        ),
        heightBx(h: 6),
        customText(
          l10n.loginSubtitle,
          fontSize: 13,
          color: AppColors.subTitle,
          alight: TextAlign.center,
          maxLine: 2,
        ),
      ],
    );
  }
}
