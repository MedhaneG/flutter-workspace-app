# Flutter Workspace App

A cross-platform productivity app built with Flutter, inspired by AppFlowy.

## Features
- Task management with priorities, due dates, and status tracking
- Rich-text note editor with pinning
- Kanban board view with drag-and-drop
- Calendar view with event integration
- Offline-first local storage
- Dark/light/system theme
- Clean Architecture (Domain/Data/Presentation)
- BLoC/Cubit state management

## Architecture
```
lib/
  core/
    error/          - Failure types
    extensions/     - Dart extensions
    injection/      - DI setup (GetIt)
    router/         - GoRouter config
    services/       - Local storage, notifications
    theme/          - Colors, themes
    utils/          - Debouncer, helpers
    widgets/        - Shared widgets
  features/
    tasks/          - Task management (full clean arch)
    notes/          - Note taking
    board/          - Kanban board
    calendar/       - Calendar view
    settings/       - App settings
test/               - Unit and widget tests
```

## Getting Started
```bash
flutter pub get
flutter run

# Run tests
flutter test

# Build for release
flutter build apk
flutter build ios
flutter build web
```

## Tech Stack
- Flutter 3.10+ / Dart 3.0+
- flutter_bloc (state management)
- go_router (navigation)
- get_it (dependency injection)
- dartz (functional programming)
- equatable (value equality)
- shared_preferences (local storage)
- uuid (ID generation)
