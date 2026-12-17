---
description: Run code generation (if needed), static analysis, and tests to verify project health.
---

# Verify and Build Workflow

1. If any `@riverpod` annotated file or `lib/routes/app_routes.dart` changed, regenerate `.g.dart` files:
   ```powershell
   dart run build_runner build --delete-conflicting-outputs
   ```
2. Run static analysis across the project:
   ```powershell
   flutter analyze
   ```
3. Run the test suite:
   ```powershell
   flutter test
   ```
