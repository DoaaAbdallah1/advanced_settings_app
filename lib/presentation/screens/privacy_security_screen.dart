import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../../domain/models/app_settings.dart';
import '../controllers/settings_controller.dart';
import '../widgets/page_header.dart';
import '../widgets/review_bar.dart';
import 'review_sheet.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key, required this.showPrivacy});
  final bool showPrivacy;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.watch<SettingsController>();
    final d = c.draft;
    final colors = Theme.of(context).colorScheme;
    final radius = switch (d.uiStyle) {
      UiStyle.rounded => 22.0,
      UiStyle.soft => 14.0,
      UiStyle.crisp => 8.0,
    };
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            PageHeader(
              title: l.t(showPrivacy ? 'privacyTitle' : 'securityTitle'),
            ),
            if (showPrivacy)
              Card(
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    l.t('privacy'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  secondary: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: .11),
                      borderRadius: BorderRadius.circular(radius),
                    ),
                    child: Icon(
                      Icons.shield_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(radius),
                  ),
                  subtitle: Text(l.t(d.privacyPublic ? 'visible' : 'onlyMe')),
                  value: d.privacyPublic,
                  onChanged: (v) => c.update(d.copyWith(privacyPublic: v)),
                ),
              )
            else
              Card(
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.all(16),
                  secondary: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: .11),
                      borderRadius: BorderRadius.circular(radius),
                    ),
                    child: Icon(
                      Icons.fingerprint_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: Text(
                    l.t('biometric'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(radius),
                  ),
                  subtitle: Text(l.t('basic')),
                  value: d.biometric,
                  onChanged: (v) => c.update(d.copyWith(biometric: v)),
                ),
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: c.hasChanges
          ? ReviewBar(
              count: c.changeCount,
              onDiscard: c.discard,
              onReview: () => showReviewSheet(context),
            )
          : null,
    );
  }
}
