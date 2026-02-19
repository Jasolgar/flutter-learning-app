# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Run on a connected Android device
flutter run -d <device-id>          # list devices: flutter devices

# Run on Linux desktop
flutter run -d linux

# Run tests
flutter test                         # all tests
flutter test test/widget_test.dart   # single file

# Lint & format
dart analyze                         # static analysis (strict — see below)
dart format .                        # format (page_width: 80)

# Dependencies
flutter pub get
flutter pub upgrade --major-versions
```

## Architecture

Clean Architecture with three layers. Dependency direction: `presentation → domain ← data`.

```
lib/
├── main.dart                    # Composition root: setupDependencies() then runApp()
├── app/
│   ├── app.dart                 # FlutterLearningApp (MaterialApp, watches ThemeProvider)
│   ├── routes.dart              # Route constants + generateRoute() — Navigator 1.0
│   └── theme/app_theme.dart     # appLightTheme / appDarkTheme (top-level ThemeData)
├── core/
│   ├── di/injection.dart        # get_it wiring — only place that imports *Impl classes
│   └── utils/validators.dart    # Top-level validator functions (no utility class)
├── domain/                      # Pure Dart — no Flutter, no get_it
│   ├── entities/product.dart
│   ├── repositories/product_repository.dart   # abstract interface class
│   └── usecases/get_products.dart
├── data/
│   ├── models/product_model.dart              # extends Product, adds fromJson/toJson
│   └── repositories/product_repository_impl.dart
└── presentation/
    ├── providers/               # ChangeNotifier ViewModels
    │   ├── product_provider.dart   # ProductStatus enum, load(), search()
    │   └── theme_provider.dart     # ThemeMode state, toggleTheme(), setThemeMode()
    ├── screens/
    │   ├── home/
    │   │   ├── home_screen.dart        # IndexedStack shell + NavigationBar (5 tabs)
    │   │   └── dashboard_screen.dart   # Tab 0: welcome banner + responsive topic grid
    │   ├── widgets_showcase/widgets_screen.dart   # Tab 1
    │   ├── products/
    │   │   ├── product_list_screen.dart    # Tab 2: search + ListView
    │   │   └── product_detail_screen.dart  # Pushed via Navigator (productDetailRoute)
    │   ├── forms/form_screen.dart          # Tab 3
    │   └── settings/settings_screen.dart  # Tab 4: RadioGroup<ThemeMode>
    └── widgets/product/product_tile.dart
```

### DI: get_it + Provider

`core/di/injection.dart` is the **only** file that imports `*Impl` classes. Everything is registered as `registerLazySingleton`. `main.dart` calls `setupDependencies()` before `runApp()`, then resolves instances for `ChangeNotifierProvider`:

```dart
ChangeNotifierProvider(create: (_) => getIt<ProductProvider>())
```

### Navigation

`routes.dart` exports two route constants (`homeRoute`, `productDetailRoute`) and `generateRoute`. `HomeScreen` uses `IndexedStack` to keep all 5 tabs alive. Push to detail screen:

```dart
Navigator.pushNamed(context, productDetailRoute, arguments: product);
```

### State loading pattern

To avoid `setState() during build`, screens trigger async loads via `addPostFrameCallback` guarded by a `_loadScheduled` flag (see `product_list_screen.dart:didChangeDependencies`).

## Strict Lint Rules

These rules catch common errors — violations are **errors**, not warnings:

| Rule | Impact |
|---|---|
| `always_use_package_imports` | All internal imports must use `package:flutter_application_1/...` |
| `avoid_classes_with_only_static_members` | Use top-level functions/variables instead of utility classes |
| `prefer_final_fields` / `prefer_final_locals` | Use `final` wherever possible |
| `always_declare_return_types` | Every function needs an explicit return type |
| `strict-casts`, `strict-inference`, `strict-raw-types` | No raw generics, no implicit casts |
| `prefer_const_constructors` | Add `const` to widget constructors wherever possible |
| `use_enums` | Prefer enums over string/int constants for state |

**API notes (Flutter 3.32+):**
- Use `.withValues(alpha: 0.x)` — `.withOpacity()` is deprecated
- Use `CardThemeData` — `CardTheme` renamed
- Use `RadioGroup<T>` — `RadioListTile.groupValue`/`onChanged` deprecated
- Use `DropdownButtonFormField(initialValue:)` — `.value` deprecated
- Wildcard params: use `_` (Dart 3 allows multiple `_` wildcards in same scope)
