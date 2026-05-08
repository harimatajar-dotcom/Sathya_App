# Sathya App — Architecture Guide

This is a Flutter app built with **MVVM + Provider**. Every new feature must follow the structure below. Do not introduce other state-management libraries (Bloc, Riverpod, GetX) unless explicitly asked.

## File Structure

```
lib/
├── main.dart                  # Entry point. Only sets up MultiProvider + runApp.
├── app.dart                   # Root MaterialApp (title, theme, home/routes).
├── core/
│   ├── constants/             # All hard-coded values live here.
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── app_dimensions.dart
│   └── theme/
│       └── app_theme.dart     # ThemeData built from constants.
├── models/                    # Plain data classes. No Flutter imports.
├── viewmodels/                # ChangeNotifier classes. State + business logic.
├── views/                     # One folder per screen. Composes widgets.
│   └── <screen_name>/
│       └── <screen_name>_view.dart
└── widgets/                   # Reusable, presentational widgets.
```

## Layer Rules

### `models/`
- Plain Dart classes only. **No `package:flutter` imports.**
- Immutable: `final` fields + `copyWith`.
- No logic beyond data shape.

### `viewmodels/`
- Extends `ChangeNotifier`.
- Owns state and exposes it via getters.
- Exposes actions as methods (`login()`, `increment()`, etc.).
- Calls `notifyListeners()` after state changes.
- **Never imports `BuildContext`, `Widget`, or anything from `package:flutter/material.dart`.** Use `package:flutter/foundation.dart` for `ChangeNotifier`.

### `views/`
- One folder per screen: `views/login/login_view.dart`.
- Read state with `Consumer<XViewModel>` or `context.watch<XViewModel>()`.
- Fire actions with `context.read<XViewModel>().someAction()`.
- **No business logic.** No `setState` for app state — only for purely-local UI state (e.g. a controller's text).
- Composes widgets from `widgets/`.

### `widgets/`
- Dumb, reusable, presentational.
- Receives data via constructor params and callbacks (`onPressed`, `onChanged`).
- **Does not read from Provider** — keeps widgets reusable across screens.

### `core/constants/`
- All colors → `app_colors.dart`
- All user-facing strings → `app_strings.dart`
- All padding/sizes/radii → `app_dimensions.dart`
- **Never hard-code these values inline in widgets.**

### `core/theme/`
- `ThemeData` built from constants.
- Views/widgets pull styling from `Theme.of(context)` rather than constants directly when possible.

### `main.dart`
- Only contains `runApp(MultiProvider(...))`.
- All ViewModels are registered here as `ChangeNotifierProvider`.

### `app.dart`
- Root `MaterialApp`. Wires title, theme, initial screen, routes.

## Adding a New Feature (Recipe)

For a feature called `Foo`:

1. **Model** → `lib/models/foo_model.dart`
2. **ViewModel** → `lib/viewmodels/foo_viewmodel.dart` (extends `ChangeNotifier`)
3. **Register** → add `ChangeNotifierProvider(create: (_) => FooViewModel())` to `MultiProvider` in `main.dart`
4. **View** → `lib/views/foo/foo_view.dart`
5. **Widgets** → break repeating UI into `lib/widgets/<widget_name>.dart`
6. **Constants** → add new colors/strings/dimensions to `core/constants/`

## Golden Rules

1. **Views and widgets never compute state. ViewModels never draw UI.**
2. **No hard-coded strings, colors, or magic numbers in widgets** — pull from `core/constants/`.
3. **No `setState` for shared state** — use a ViewModel.
4. **Widgets in `widgets/` must not depend on Provider** — pass data in via params.
5. **One ViewModel per feature**, not one giant ViewModel for the whole app.

## Dependencies

- `provider: ^6.1.2` — state management. Do not swap without asking.

## Commands

- `flutter pub get` — install deps
- `flutter analyze` — must be clean before considering work done
- `flutter test` — run widget tests
- `flutter run` — launch on device/emulator
