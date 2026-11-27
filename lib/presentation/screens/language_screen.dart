import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../controllers/settings_controller.dart';
import '../widgets/page_header.dart';
import '../widgets/review_bar.dart';
import '../widgets/settings_group.dart';
import 'review_sheet.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static const languages = [
    ('en', 'English', 'English'),
    ('fr', 'Français', 'French'),
    ('es', 'Español', 'Spanish'),
    ('de', 'Deutsch', 'German'),
    ('pt', 'Português', 'Portuguese'),
    ('it', 'Italiano', 'Italian'),
    ('ar', 'العربية', 'Arabic'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.watch<SettingsController>();
    final l = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            PageHeader(title: l.t('language')),
            const SizedBox(height: 0),

            SettingsGroup(
              children: languages.map((item) {
                final isSelected = c.draft.languageCode == item.$1;

                return InkWell(
                  onTap: () {
                    c.update(c.draft.copyWith(languageCode: item.$1));
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        // Language code.
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(alpha: 0.10),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            item.$1.toUpperCase(),
                            style: TextStyle(
                              color: colors.primary,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // Language names.
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.$2,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                item.$3,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),

                        // Selected indicator.
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 0),
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? colors.primary
                                : Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? colors.primary
                                  : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check_rounded,
                                  size: 17,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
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
