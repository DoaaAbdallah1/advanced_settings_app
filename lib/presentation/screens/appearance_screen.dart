import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/models/app_settings.dart';
import '../controllers/settings_controller.dart';
import '../widgets/page_header.dart';
import '../widgets/review_bar.dart';
import '../widgets/section_label.dart' show SectionLabel;
import 'review_sheet.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});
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
            PageHeader(title: l.t('appearanceTitle')),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.t('preview'),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l.t('previewText'),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Builder(
                        builder: (context) {
                          final colors = Theme.of(context).colorScheme;

                          final radius = switch (d.uiStyle) {
                            UiStyle.rounded => 22.0,
                            UiStyle.soft => 14.0,
                            UiStyle.crisp => 8.0,
                          };

                          return FilledButton(
                            onPressed: () {},
                            style: FilledButton.styleFrom(
                              backgroundColor: colors.primary.withOpacity(0.2),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 9,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(radius),
                              ),
                            ),
                            child: Text(
                              l.t('open'),
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SectionLabel('${l.t('themeColor')} · ${l.t(d.palette.name)}'),

            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 12,
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceAround,
                  spacing: 12,
                  runSpacing: 16,
                  children: ThemePalette.values.map((p) {
                    final color = AppTheme.colors[p]!;
                    final selected = d.palette == p;

                    return InkWell(
                      onTap: () => c.update(d.copyWith(palette: p)),
                      borderRadius: BorderRadius.circular(30),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        width: 46,
                        height: 46,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected
                                ? Theme.of(context).colorScheme.onSurface
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: color,
                          ),
                          child: null,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            SectionLabel(
              '${l.t('textSize')} · ${l.t(d.textScale.name == 'normal'
                  ? 'default'
                  : d.textScale.name == 'xLarge'
                  ? 'xlarge'
                  : d.textScale.name)}',
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: TextScale.values.map((s) {
                    final selected = d.textScale == s;

                    final radius = switch (d.uiStyle) {
                      UiStyle.rounded => 22.0,
                      UiStyle.soft => 14.0,
                      UiStyle.crisp => 8.0,
                    };
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(3),
                        child: InkWell(
                          onTap: () => c.update(d.copyWith(textScale: s)),
                          borderRadius: BorderRadius.circular(radius),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            decoration: BoxDecoration(
                              color: selected
                                  ? Theme.of(context)
                                        .colorScheme
                                        .primaryContainer
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(radius),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Aa',
                                  style: TextStyle(
                                    fontSize:
                                        14 + TextScale.values.indexOf(s) * 3,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l.t(
                                    s.name == 'normal'
                                        ? 'default'
                                        : s.name == 'xLarge'
                                        ? 'xlarge'
                                        : s.name,
                                  ),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            SectionLabel('${l.t('uiStyle')} · ${l.t(d.uiStyle.name)}'),
            Row(
              children: UiStyle.values.map((s) {
                final selected = d.uiStyle == s;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      onTap: () => c.update(d.copyWith(uiStyle: s)),
                      borderRadius: BorderRadius.circular(16),
                      child: Card(
                        color: selected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Column(
                            children: [
                              Container(
                                width: 42,
                                height: 30,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radius(s),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                l.t(s.name),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
