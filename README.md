# Advanced Settings App

A standalone Flutter application demonstrating a flexible settings experience with live previews, customizable appearance, multilingual support, local persistence, and a review-before-save workflow.

## App Demo

[▶ Watch Advanced Settings App Demo](https://github.com/user-attachments/assets/146f2183-b21b-46ef-9eb6-68cef65b95d2)

## Features

- Draft settings with live previews.
- Review, discard, or save pending changes.
- Light and dark themes.
- Multiple theme color palettes.
- Adjustable text sizes.
- Three UI styles: Rounded, Soft, and Crisp.
- Localization: English, French, Spanish, German, Portuguese, Italian, and Arabic.
- Notification preferences.
- Privacy and security settings.
- Local persistence using SharedPreferences.

## Getting Started

### Requirements
- Flutter SDK (Dart SDK constraint: ^3.13.7).

### Run the app

```bash
git clone https://github.com/DoaaAbdallah1/advanced_settings_app.git
cd advanced_settings_app
flutter pub get
flutter run
```

## Project Structure

```text
lib/
├── core/
│   ├── localization/
│   └── theme/
├── data/
│   └── repositories/
├── domain/
│   ├── models/
│   └── repositories/
├── presentation/
│   ├── controllers/
│   ├── screens/
│   └── widgets/
└── main.dart
```

## Architecture and SOLID Principles

- **SRP:** Each layer has a focused responsibility.
- **OCP:** Theme palettes, text scales, and UI styles are centrally configured.
- **LSP:** Repository implementations can be substituted through the same contract.
- **ISP:** Reading and writing are separated into SettingsReader and SettingsWriter.
- **DIP:** SettingsController depends on the repository abstraction, with the concrete implementation injected in main.dart.

## State Management and Persistence

The app uses Provider for state management and SharedPreferences for local persistence.

The controller maintains separate saved and draft settings:

1. Changes update the draft state and appear in live previews.
2. The review screen displays pending changes.
3. Discarding restores the saved settings.
4. Saving commits the draft through the repository.

The repository implementation is isolated behind domain contracts, allowing the storage technology to be replaced without coupling the UI or controller to it.

## Dependencies

- [Provider](https://pub.dev/packages/provider)
- [SharedPreferences](https://pub.dev/packages/shared_preferences)