---
name: debug-and-solve
description: >-
  Use this skill when diagnosing bugs, state issues, layout overflows, routing errors,
  or API failures in ten_ms_notice_board quickly and accurately.
---

# Debug and Solve

Follow this fast triage path to pinpoint root causes without wasted exploration.

## Step 1: Trace the Exact Layer
Map the symptom to the responsible layer:
- **Navigation / Startup**: `lib/main.dart` -> `lib/my_app.dart` -> `lib/routes/app_routes.dart` -> `SplashController`
- **UI / Overflow / Styling**: `lib/features/<feature>/presentation/screens/` -> `widgets/` -> `lib/core/common/widgets/` -> `lib/core/utils/theme/theme.dart` & `app_sizer.dart`
- **State / Rebuild / Null Reset**: `lib/features/<feature>/presentation/providers/` (check `copyWith` sentinel usage, `ref.watch` vs `ref.read`, `Future.microtask`, `ref.mounted`)
- **Networking / Auth / 401**: `NetworkCaller` -> `AuthInterceptor` -> `ApiResponseHandler` -> `ApiErrorHandler` -> `StorageService`

## Step 2: Check Known Project Pitfalls
1. **Font Leakage**: `AppTheme` defaults to `GoogleFonts.smoochSans()`. If text renders in the wrong font, ensure `GoogleFonts.inter(...)` (or `CustomText`) is applied explicitly.
2. **Nullable `copyWith` Bugs**: Standard `field ?? this.field` cannot reset a nullable field to `null`. Verify `_sentinel` is used when clearing `errorMessage` or `expandedNoticeId`.
3. **Codegen Drift**: If a `@riverpod` provider or `app_routes.dart` was edited, check whether `*.g.dart` is out of date and run `dart run build_runner build --delete-conflicting-outputs`.
4. **Sizer Initialization**: `AppSizes().init(context)` and `Sizer` are initialized in `MyApp`. Widget tests pumping a single screen directly without `Sizer` may fail if that screen uses `.w`/`.h`/`.sp`—wrap the test widget in `Sizer` or `MyApp`.
5. **Async Disposal**: Always check `if (!ref.mounted) return;` after `await` or inside `Timer` callbacks in `@riverpod` notifiers.

## Step 3: Apply Minimal Fix & Verify
1. Make the smallest surgical change that fixes the root cause while preserving architecture.
2. Run `flutter analyze` and `flutter test` after the final edit.
