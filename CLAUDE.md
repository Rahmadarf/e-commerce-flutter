# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Flutter e-commerce UI app (Dart SDK ^3.12.2). No state management library — all state lives in StatefulWidget classes. Routes registered in `lib/main.dart`.

## Commands

```bash
flutter pub get           # install dependencies
flutter analyze           # lint + static analysis
flutter test              # run tests
flutter run               # run on connected device
```

Single test: `flutter test test/<file>_test.dart`

## Architecture

- **Routes**: all defined in `main.dart` `routes` map. New pages must be added there.
- **Navigation**: `Navigator.pushNamed(context, 'RouteName')` only. No go_router or auto_route.
- **Pages** (`lib/pages/`): one file per screen. Auth lives in `pages/auth/`.
- **Widgets** (`lib/ui/widget/`): reusable components referenced by pages.
- **Assets**: images under `assets/images/` — declare new paths in `pubspec.yaml` under `flutter.assets` then re-run `flutter pub get`.

## Conventions

- File naming: existing widgets use PascalCase with `.dart` extension (e.g. `HomeAppBar.dart`). Match the style of the file you're editing, not a canonical convention.
- Primary color: `Colors.blue` throughout.
- `curved_navigation_bar` drives the 3-tab shell (Home / Cart / Account) in `HomePage`. The PageView index must stay in sync with the nav bar index.
- `ItemWidget` has hardcoded placeholder data (product names list + `assets/images/items/{1..4}.png`). Real product data not yet wired up.
