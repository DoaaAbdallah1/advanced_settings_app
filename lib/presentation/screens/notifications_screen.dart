import 'package:advanced_settings_app/presentation/widgets/settings_group.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../../domain/models/app_settings.dart';
import '../controllers/settings_controller.dart';
import '../widgets/page_header.dart';
import '../widgets/review_bar.dart';
import '../widgets/section_label.dart';
import 'review_sheet.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.watch<SettingsController>();
    final d = c.draft;


    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            PageHeader(title: l.t('notificationsTitle')),

            SectionLabel(l.t('alerts')),
            SettingsGroup(
              children: [
                _switch(
                  context,
                  l.t('push'),
                  l.t('onDevice'),
                  Icons.notifications_active_outlined,
                  d.pushNotifications,
                
                  (v) => c.update(d.copyWith(pushNotifications: v)),
                ),
                _switch(
                  context,
                  l.t('messages'),
                  l.t('direct'),
                  Icons.chat_bubble_outline_rounded,
                  d.messages,
                
                  (v) => c.update(d.copyWith(messages: v)),
                ),
                _switch(
                  context,
                  l.t('promotions'),
                  l.t('offers'),
                  Icons.local_offer_outlined,
                  d.promotions,
                
                  (v) => c.update(d.copyWith(promotions: v)),
                ),
              ],
            ),

            SectionLabel(l.t('notificationsTitle')),
            SettingsGroup(
              children: [
                _switch(
                  context,
                  l.t('sound'),
                  l.t('tone'),
                  Icons.volume_up_outlined,
                  d.sound,
                
                  (v) => c.update(d.copyWith(sound: v)),
                ),
                _switch(
                  context,
                  l.t('vibration'),
                  l.t('haptic'),
                  Icons.vibration_rounded,
                  d.vibration,
                  
                  (v) => c.update(d.copyWith(vibration: v)),
                ),
              ],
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

  Widget _switch(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
      final c = context.watch<SettingsController>();
    final d = c.draft;
    final colors = Theme.of(context).colorScheme;

    final radius = switch (d.uiStyle) {
      UiStyle.rounded => 22.0,
      UiStyle.soft => 14.0,
      UiStyle.crisp => 8.0,
    };
  return  SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      secondary: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: colors.primary.withValues(alpha: .11),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Icon(icon, color: Theme.of(context).colorScheme.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
    );
  }
}
