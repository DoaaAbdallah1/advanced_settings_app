import 'package:flutter/material.dart';

enum UiStyle { rounded, soft, crisp }

enum TextScale { small, normal, large, xLarge }

enum ThemePalette { violet, rose, coral, orange, turquoise, blue, green }

@immutable
class AppSettings {
  const AppSettings({
    this.darkMode = false,
    this.palette = ThemePalette.violet,
    this.textScale = TextScale.normal,
    this.uiStyle = UiStyle.rounded,
    this.languageCode = 'en',
    this.pushNotifications = true,
    this.messages = true,
    this.promotions = false,
    this.sound = true,
    this.vibration = true,
    this.privacyPublic = true,
    this.biometric = false,
  });

  final bool darkMode;
  final ThemePalette palette;
  final TextScale textScale;
  final UiStyle uiStyle;
  final String languageCode;
  final bool pushNotifications;
  final bool messages;
  final bool promotions;
  final bool sound;
  final bool vibration;
  final bool privacyPublic;
  final bool biometric;

  AppSettings copyWith({
    bool? darkMode,
    ThemePalette? palette,
    TextScale? textScale,
    UiStyle? uiStyle,
    String? languageCode,
    bool? pushNotifications,
    bool? messages,
    bool? promotions,
    bool? sound,
    bool? vibration,
    bool? privacyPublic,
    bool? biometric,
  }) => AppSettings(
    darkMode: darkMode ?? this.darkMode,
    palette: palette ?? this.palette,
    textScale: textScale ?? this.textScale,
    uiStyle: uiStyle ?? this.uiStyle,
    languageCode: languageCode ?? this.languageCode,
    pushNotifications: pushNotifications ?? this.pushNotifications,
    messages: messages ?? this.messages,
    promotions: promotions ?? this.promotions,
    sound: sound ?? this.sound,
    vibration: vibration ?? this.vibration,
    privacyPublic: privacyPublic ?? this.privacyPublic,
    biometric: biometric ?? this.biometric,
  );

  Map<String, Object> toMap() => {
    'darkMode': darkMode,
    'palette': palette.name,
    'textScale': textScale.name,
    'uiStyle': uiStyle.name,
    'languageCode': languageCode,
    'pushNotifications': pushNotifications,
    'messages': messages,
    'promotions': promotions,
    'sound': sound,
    'vibration': vibration,
    'privacyPublic': privacyPublic,
    'biometric': biometric,
  };

  static AppSettings fromMap(Map<String, Object?> map) => AppSettings(
    darkMode: map['darkMode'] as bool? ?? false,
    palette: ThemePalette.values.firstWhere(
      (e) => e.name == map['palette'],
      orElse: () => ThemePalette.violet,
    ),
    textScale: TextScale.values.firstWhere(
      (e) => e.name == map['textScale'],
      orElse: () => TextScale.normal,
    ),
    uiStyle: UiStyle.values.firstWhere(
      (e) => e.name == map['uiStyle'],
      orElse: () => UiStyle.rounded,
    ),
    languageCode: map['languageCode'] as String? ?? 'en',
    pushNotifications: map['pushNotifications'] as bool? ?? true,
    messages: map['messages'] as bool? ?? true,
    promotions: map['promotions'] as bool? ?? false,
    sound: map['sound'] as bool? ?? true,
    vibration: map['vibration'] as bool? ?? true,
    privacyPublic: map['privacyPublic'] as bool? ?? true,
    biometric: map['biometric'] as bool? ?? false,
  );

  @override
  bool operator ==(Object other) =>
      other is AppSettings && toMap().toString() == other.toMap().toString();
  @override
  int get hashCode => toMap().toString().hashCode;
}
