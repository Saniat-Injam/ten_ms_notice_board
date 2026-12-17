---
description: Convert a provided design image or screenshot into pixel-perfect Flutter UI matching project conventions.
---

# UI From Image Workflow

1. Inspect the provided image thoroughly and extract layout structure, spacing, hex colors, border widths/radii, shadows, icon styles, and typography (`GoogleFonts.inter` weights, sizes, line-heights).
2. Check `lib/core/common/widgets/` and `lib/core/utils/constants/` for reusable widgets, colors, and asset paths.
3. Implement decomposed, stateless UI widgets in `lib/features/<feature>/presentation/widgets/` and wire them in a `ConsumerWidget` screen under `presentation/screens/`.
4. Ensure all states (loading, empty, error, selected/unselected, expanded/collapsed) and text-overflow guards are handled cleanly.
5. Register the route in `lib/routes/app_routes.dart` if adding a new screen.
6. Run `flutter analyze` and `flutter test` to verify zero lints and clean widget rendering.
