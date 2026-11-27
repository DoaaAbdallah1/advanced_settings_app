import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../../domain/models/app_settings.dart';
import '../../presentation/controllers/settings_controller.dart';
import '../widgets/review_bar.dart';
import '../widgets/section_label.dart';
import '../widgets/settings_group.dart';
import '../widgets/settings_tile.dart';
import 'appearance_screen.dart';
import 'language_screen.dart';
import 'notifications_screen.dart';
import 'privacy_security_screen.dart';
import 'review_sheet.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.watch<SettingsController>();
    final d = c.draft;

    final radius = switch (d.uiStyle) {
      UiStyle.rounded => 22.0,
      UiStyle.soft => 14.0,
      UiStyle.crisp => 8.0,
    };

    final appearanceSummary =
        '${_palette(l, d.palette.name)} · ${l.t(d.textScale.name == 'normal'
            ? 'default'
            : d.textScale.name == 'xLarge'
            ? 'xlarge'
            : d.textScale.name)} · ${l.t(d.uiStyle.name)}';
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
          children: [
            Text(
              l.t('settings'),
              style: Theme.of(context).textTheme.displaySmall
                  ?.copyWith(fontWeight: FontWeight.w900, letterSpacing: -1.2),
            ),
            const SizedBox(height: 5),
            Text(
              l.t('tagline'),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                secondary: Icon(
                  d.darkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  l.t('dark'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(l.t('darkHint')),
                value: d.darkMode,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                onChanged: (v) => c.update(d.copyWith(darkMode: v)),
              ),
            ),

            SectionLabel(l.t('personal')),
            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.palette_outlined,
                  title: l.t('appearance'),
                  subtitle: appearanceSummary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AppearanceScreen()),
                  ),
                ),
                SettingsTile(
                  icon: Icons.language_rounded,
                  title: l.t('language'),
                  subtitle: _languageName(d.languageCode),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LanguageScreen()),
                  ),
                ),
              ],
            ),

            SectionLabel(l.t('alerts')),
            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.notifications_none_rounded,
                  title: l.t('notifications'),
                  subtitle: l.t('messagesPromos'),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  ),
                ),
              ],
            ),

            SectionLabel(l.t('privacySecurity')),
            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.lock_outline_rounded,
                  title: l.t('privacy'),
                  subtitle: l.t(d.privacyPublic ? 'visible' : 'onlyMe'),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PrivacySecurityScreen(showPrivacy: true),
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.shield_outlined,
                  title: l.t('security'),
                  subtitle: l.t(d.biometric ? 'biometric' : 'basic'),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PrivacySecurityScreen(showPrivacy: false),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 90),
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

  static String _languageName(String code) =>
      const {
        'en': 'English',
        'fr': 'Français',
        'es': 'Español',
        'de': 'Deutsch',
        'pt': 'Português',
        'it': 'Italiano',
        'ar': 'العربية',
      }[code] ??
      'English';
  static String _palette(AppLocalizations l, String value) => l.t(value);
}
