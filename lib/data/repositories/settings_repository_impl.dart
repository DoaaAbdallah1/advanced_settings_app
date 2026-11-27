import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

/// Concrete persistence adapter. The domain/controller depend only on the contract.
class SettingsRepositoryImpl implements SettingsRepository {
  static const _storageKey = 'advanced_settings_v1';

  @override
  Future<AppSettings> read() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(_storageKey);
    if (raw == null) return const AppSettings();
    try {
      return AppSettings.fromMap(
        Map<String, Object?>.from(jsonDecode(raw) as Map),
      );
    } catch (_) {
      // A malformed or outdated cache safely falls back to defaults.
      return const AppSettings();
    }
  }

  @override
  Future<void> save(AppSettings settings) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_storageKey, jsonEncode(settings.toMap()));
  }
}
