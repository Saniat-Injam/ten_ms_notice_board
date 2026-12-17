---
name: implement-feature
description: >-
  Use this skill when adding a new feature, screen, provider, model, or repository
  to ten_ms_notice_board while maintaining its feature-first Riverpod + GoRouter architecture.
---

# Implement Feature

Use `lib/features/notice_board/` as the reference implementation for all new features.

## Step 1: Scaffold Feature Directories
Create only the directories needed under `lib/features/<feature_name>/`:
```text
lib/features/<feature_name>/
├── data/
│   ├── models/
│   └── repositories/
├── domain/
└── presentation/
    ├── providers/
    ├── screens/
    └── widgets/
```

## Step 2: Data Layer
1. **Models** (`data/models/`):
   - Use immutable classes with `const` constructors, `final` fields, and `copyWith(...)`.
   - Use Dart enums with display labels where appropriate (e.g., `enum NoticeCategory { exams('Exams'); const NoticeCategory(this.label); final String label; }`).
2. **Repositories** (`data/repositories/`):
   - For API calls, inject `NetworkCaller` (`lib/core/services/api_services/network_caller.dart`), define endpoints in `AppUrls`, and check `ResponseData.isSuccess`.
   - For local persistence, use `SharedPreferences` or `StorageService`.

## Step 3: State Management (`presentation/providers/`)
1. Define a `Provider<XRepository>` for dependency injection.
2. Define an immutable `<Feature>State` class with:
   - `const` constructor and sensible defaults
   - Derived getters (e.g., `filteredItems`, `hasUnread`)
   - `_sentinel = Object()` pattern in `copyWith` for nullable fields (`expandedId`, `errorMessage`, etc.)
3. Define `NotifierProvider<XNotifier, XState>(XNotifier.new)`:
   - Trigger initial load via `Future.microtask(...)` in `build()` and return initial loading state.
   - Use optimistic UI updates with try/catch rollback when mutating local/remote state.
   - If using `@riverpod` codegen instead, add `part '<file>.g.dart';`, guard async gaps with `if (!ref.mounted) return;`, and run `dart run build_runner build --delete-conflicting-outputs`.

## Step 4: Presentation & Routing
1. Build the screen as a `ConsumerWidget` in `presentation/screens/` and extract sub-components into `presentation/widgets/`.
2. Add the route constant to `AppRoutes` and `GoRoute` entry to `AppRoutes.router` in `lib/routes/app_routes.dart`.

## Step 5: Verify
1. Run `flutter analyze`.
2. Add or update widget/unit tests in `test/` and run `flutter test`.
