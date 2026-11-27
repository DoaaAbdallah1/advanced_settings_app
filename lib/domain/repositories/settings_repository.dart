import '../models/app_settings.dart';

// ISP: read and write contracts are separate and narrowly scoped.
abstract interface class SettingsReader {
  Future<AppSettings> read();
}

abstract interface class SettingsWriter {
  Future<void> save(AppSettings settings);
}

abstract interface class SettingsRepository
    implements SettingsReader, SettingsWriter {}
