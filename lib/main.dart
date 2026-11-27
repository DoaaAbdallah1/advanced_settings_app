
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/localization/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/settings_repository_impl.dart';
import 'domain/repositories/settings_repository.dart';
import 'presentation/controllers/settings_controller.dart';
import 'presentation/screens/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // DIP: Inject the repository abstraction into the controller.
  final SettingsRepository repository = SettingsRepositoryImpl();

  runApp(
    ChangeNotifierProvider(
      create: (_) => SettingsController(repository)..load(),
      child: const SettingsApp(),
    ),
  );
}

class SettingsApp extends StatelessWidget {
  const SettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsController>(
      builder: (context, settings, _) {
        final locale = Locale(settings.draft.languageCode);

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Advanced Settings',

          // App themes.
          theme: AppTheme.light(settings.draft),
          darkTheme: AppTheme.dark(settings.draft),
          themeMode: settings.draft.darkMode
              ? ThemeMode.dark
              : ThemeMode.light,

          // App language.
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates:
              AppLocalizations.localizationsDelegates,

          // Apply the selected text size across the app.
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);

            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(
                  AppTheme.scale(settings.draft.textScale),
                ),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },

          home: const SettingsScreen(),
        );
      },
    );
  }
}
