---
trigger: always_on
description: Core architecture, state management, routing, networking, and coding standards for ten_ms_notice_board.
---

# Project Architecture & Coding Standards

## Tech Stack
- **Framework**: Flutter (Dart SDK `^3.13.5`, Material 3, `flutter_lints: ^6.0.0`)
- **State Management**: Riverpod 3 (`flutter_riverpod: ^3.5.0`, `riverpod_annotation: ^4.0.8`)
- **Navigation**: `go_router: ^18.2.1` configured in `lib/routes/app_routes.dart`
- **Networking**: `dio: ^5.11.1` wrapped by `NetworkCaller` (`lib/core/services/api_services/network_caller.dart`)
- **Typography**: `google_fonts: ^6.3.2`
- **Local Storage**: `shared_preferences: ^2.5.3` (`StorageService` or feature repositories)

## Directory Structure
```text
lib/
├── main.dart                     # ProviderScope, portrait lock, Logger.init
├── my_app.dart                   # ConsumerWidget, AppSizes().init, Sizer, MaterialApp.router
├── routes/
│   ├── app_routes.dart           # AppRoutes constants + GoRouter + appRouterProvider
│   └── app_routes.g.dart
├── core/
│   ├── common/
│   │   ├── screens/              # ErrorScreen
│   │   └── widgets/              # CustomText, CustomSubmitButton, CustomOutlineButton,
│   │                             # CustomTextFormField, CustomDropdownField, TextWithArrow
│   ├── models/                   # ResponseData
│   ├── services/
│   │   ├── api_services/         # NetworkCaller, handlers/, interceptors/
│   │   └── other_services/       # StorageService, FirebaseMessagingService, LocalNotificationService
│   └── utils/
│       ├── constants/            # AppColors, AppSizes, AppSizer, AppText, AppUrls,
│       │                         # IconPath, ImagePath, LogoPath, enums.dart
│       ├── helpers/              # AppHelper, PlatformUtils, ThemeHelper
│       ├── logging/              # AppLoggerHelper, Logger
│       ├── theme/                # AppTheme + custom_themes/
│       └── validators/           # AppValidator
└── features/<feature_name>/
    ├── data/
    │   ├── models/               # Immutable models with const constructor & copyWith
    │   └── repositories/         # Data sources (NetworkCaller / SharedPreferences)
    ├── domain/                   # Domain contracts/entities (if needed)
    └── presentation/
        ├── providers/            # Riverpod NotifierProvider / @riverpod controllers
        ├── screens/              # ConsumerWidget screens
        └── widgets/              # Decomposed feature-specific widgets
```

## Strict Conventions
1. **State Management (Riverpod Only)**:
   - Never use GetX (ignore commented-out GetX templates in `lib/features/nav_bar/`).
   - Prefer `NotifierProvider<XNotifier, XState>` with an immutable `XState` class and `_sentinel` `copyWith` for nullable fields (reference: `lib/features/notice_board/presentation/providers/notice_board_provider.dart`).
   - If using `@riverpod` codegen (`part '*.g.dart'`), always guard async callbacks with `if (!ref.mounted) return;` and run `dart run build_runner build --delete-conflicting-outputs`.
   - Keep business logic, filtering, and optimistic updates with rollback inside the Notifier/Controller—never inside `build()`.
2. **Routing (`GoRouter`)**:
   - Define route path constants in `AppRoutes` (`lib/routes/app_routes.dart`) and register `GoRoute` entries in `AppRoutes.router`.
   - Navigate via `ref.read(appRouterProvider).go(...)` / `context.go(...)` / `context.push(...)`.
3. **Networking (`NetworkCaller`)**:
   - Never instantiate raw `Dio()` or `http` in features. Always use `NetworkCaller` and handle `ResponseData` (`isSuccess`, `statusCode`, `errorMessage`, `responseData`, `isCancelled`).
   - Register endpoints in `AppUrls` (`lib/core/utils/constants/app_urls.dart`).
4. **Assets & Constants**:
   - Register asset paths in `IconPath`, `ImagePath`, or `LogoPath` (`lib/core/utils/constants/`).
   - Use `AppLoggerHelper` for logging instead of `print()`.
5. **Code Quality**:
   - Keep screens focused on layout and state wiring; extract cards, chips, banners, and list items into `presentation/widgets/`.
   - Use `const` constructors wherever possible and `withValues(alpha: ...)` instead of deprecated `withOpacity(...)`.
   - Run `flutter analyze` after every code change.
