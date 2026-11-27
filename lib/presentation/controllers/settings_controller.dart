import 'package:flutter/foundation.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

/// SRP: owns only draft/saved settings state and the review/commit workflow.
class SettingsController extends ChangeNotifier {
  SettingsController(this._repository);
  final SettingsRepository _repository;
  AppSettings saved = const AppSettings();
  AppSettings _draft = const AppSettings();
  AppSettings get draft => _draft;
  bool get hasChanges => _draft != saved;
  int get changeCount {
    final a = saved.toMap(), b = _draft.toMap();
    return a.keys.where((key) => a[key] != b[key]).length;
  }

  Future<void> load() async {
    saved = await _repository.read();
    _draft = saved;
    notifyListeners();
  }

  void update(AppSettings value) {
    _draft = value;
    notifyListeners();
  }

  void discard() {
    _draft = saved;
    notifyListeners();
  }

  Future<void> save() async {
    await _repository.save(_draft);
    saved = _draft;
    notifyListeners();
  }

  List<SettingChange> get changes {
    final oldMap = saved.toMap(), newMap = _draft.toMap();
    return oldMap.keys
        .where((key) => oldMap[key] != newMap[key])
        .map(
          (key) => SettingChange(
            key,
            _display(key, oldMap[key]),
            _display(key, newMap[key]),
          ),
        )
        .toList();
  }

  String _display(String key, Object? value) {
    if (value is bool) return value ? 'On' : 'Off';
    if (value is String) return value;
    return value.toString();
  }
}

class SettingChange {
  const SettingChange(this.key, this.oldValue, this.newValue);
  final String key, oldValue, newValue;
}
