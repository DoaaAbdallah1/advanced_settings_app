import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../../domain/models/app_settings.dart';
import '../controllers/settings_controller.dart';

void showReviewSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) => const _ReviewSheet(),
  );
}

class _ReviewSheet extends StatelessWidget {
  const _ReviewSheet();
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final controller = context.watch<SettingsController>();
    final changes = controller.changes;

    final d = controller.draft;
    final radius = switch (d.uiStyle) {
      UiStyle.rounded => 22.0,
      UiStyle.soft => 14.0,
      UiStyle.crisp => 8.0,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.t('reviewTitle'),
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text('${changes.length} ${l.t('ready')}'),
          const SizedBox(height: 18),
          SizedBox(
            height: MediaQuery.of(context).size.height * .48,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: changes.length,
              separatorBuilder: (_, __) => const Divider(height: 20),
              itemBuilder: (_, i) {
                final item = changes[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _label(l, item.key),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Expanded(
                          child: _value(
                            context,
                            l,
                            l.t('old'),
                            item.oldValue,
                            radius,
                          ),
                        ),
                        const Icon(Icons.arrow_forward_rounded, size: 18),
                        Expanded(
                          child: _value(
                            context,
                            l,
                            l.t('new'),
                            item.newValue,
                            radius,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                padding: EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
              ),
              onPressed: () async {
                await controller.save();
                if (context.mounted) {
                  Navigator.pop(context);

                  final theme = Theme.of(context);
                  final colors = theme.colorScheme;

                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: colors.primaryContainer,
                        elevation: 0,
                        margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(radius),
                          side: BorderSide(
                            color: colors.primary.withValues(alpha: 0.18),
                          ),
                        ),
                        duration: const Duration(seconds: 3),
                        content: Row(
                          children: [
                            Icon(
                              Icons.check_circle_rounded,
                              color: colors.primary,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                l.t('saved'),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onPrimaryContainer,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                }
              },
              child: Text(l.t('save')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _value(
    BuildContext context,
    AppLocalizations l,
    String label,
    String value,
    double radius,
  ) => Container(
    padding: const EdgeInsets.all(10),
    margin: const EdgeInsets.symmetric(horizontal: 5),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(radius),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall),
        Text(
          _prettyValue(l, value),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
  String _prettyValue(AppLocalizations l, String value) {
    if (value == 'On') return l.t('on');
    if (value == 'Off') return l.t('off');
    const languageNames = {
      'en': 'English',
      'fr': 'Français',
      'es': 'Español',
      'de': 'Deutsch',
      'pt': 'Português',
      'it': 'Italiano',
    };
    if (languageNames.containsKey(value)) return languageNames[value]!;
    const enumKeys = {
      'violet': 'violet',
      'rose': 'rose',
      'coral': 'coral',
      'orange': 'orange',
      'turquoise': 'turquoise',
      'blue': 'blue',
      'green': 'green',
      'rounded': 'rounded',
      'soft': 'soft',
      'crisp': 'crisp',
      'small': 'small',
      'normal': 'default',
      'large': 'large',
      'xLarge': 'xlarge',
    };
    return enumKeys.containsKey(value) ? l.t(enumKeys[value]!) : value;
  }

  String _label(AppLocalizations l, String key) {
    switch (key) {
      case 'darkMode':
        return l.t('dark');

      case 'palette':
        return l.t('themeColor');

      case 'textScale':
        return l.t('textSize');

      case 'uiStyle':
        return l.t('uiStyle');

      case 'languageCode':
        return l.t('language');

      case 'pushNotifications':
        return l.t('push');

      case 'messages':
        return l.t('messages');

      case 'promotions':
        return l.t('promotions');

      case 'sound':
        return l.t('sound');

      case 'vibration':
        return l.t('vibration');

      case 'privacyPublic':
        return l.t('privacy');

      case 'biometric':
        return l.t('security');

      default:
        return key;
    }
  }
}
