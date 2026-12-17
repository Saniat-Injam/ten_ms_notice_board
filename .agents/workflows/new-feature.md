---
description: End-to-end workflow for implementing a new feature slice in ten_ms_notice_board.
---

# New Feature Workflow

1. Create the feature structure under `lib/features/<feature_name>/` (`data/models/`, `data/repositories/`, `domain/`, `presentation/providers/`, `presentation/screens/`, `presentation/widgets/`).
2. Implement immutable model(s) with `const` constructors and `copyWith`.
3. Implement the repository using `NetworkCaller` (`ResponseData`) or `SharedPreferences`.
4. Implement the Riverpod `NotifierProvider` and immutable state class (using `_sentinel` `copyWith` for nullable fields and optimistic updates where appropriate).
5. Build the `ConsumerWidget` screen and decomposed widgets.
6. Register the route in `lib/routes/app_routes.dart` (`AppRoutes` + `GoRouter`).
7. Run `dart run build_runner build --delete-conflicting-outputs` if any `@riverpod` codegen files were added or modified.
8. Run `flutter analyze` and `flutter test` to verify everything passes.
