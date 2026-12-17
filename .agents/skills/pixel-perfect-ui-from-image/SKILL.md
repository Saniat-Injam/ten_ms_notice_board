---
name: pixel-perfect-ui-from-image
description: >-
  Use this skill whenever the user provides a UI screenshot, mockup, or Figma image
  and asks to build or update a Flutter screen or widget to match the design pixel-perfectly.
---

# Pixel-Perfect UI From Image

Follow this structured procedure to translate any design image into clean, modular, pixel-accurate Flutter code matching `ten_ms_notice_board` conventions.

## Step 1: Decompose the Design Visually
Before writing code, inspect the image top-to-bottom and extract:
1. **Viewport & Background**: Scaffold background color, `SafeArea` insets, top/horizontal/bottom outer padding (typical baseline: `20` horizontal, `16` top).
2. **Hierarchy & Sections**: Header bar (title, action links/icons), filter/tab strips, scrollable body (`ListView.separated` / `GridView`), floating/pinned footers or banners (`Stack` + `Positioned`).
3. **Spacing & Proportions**: Measure relative gaps between elements (`4`, `8`, `10`, `12`, `14`, `16`, `18`, `20`, `24`) against the `390 x 844` mobile baseline (`AppSizer`).
4. **Exact Visual Tokens**:
   - **Colors**: Background, surface/card fill, border hex, active/accent hex, primary text, muted/read/disabled text, icon container fill, shadow (`color.withValues(alpha: ...)`, `blurRadius`, `offset`).
   - **Typography**: Use `GoogleFonts.inter(...)` explicitly (avoid inheriting `AppTheme`'s `smoochSans`). Record `fontSize`, `fontWeight`, `height`, `letterSpacing`, and `color` for every text role.
   - **Shapes**: Corner radii (`8`, `10`, `12`, `20`, `StadiumBorder`), border thickness (`0.5` or `1.0`), icon container dimensions (e.g., `44x44` with `10` radius).

## Step 2: Map Reusable vs. Feature Widgets
1. Check `lib/core/common/widgets/` first (`CustomText`, `CustomSubmitButton`, `CustomOutlineButton`, `CustomTextFormField`, `CustomDropdownField`, `TextWithArrow`). Reuse them if they match the visual spec cleanly.
2. For design-specific cards, chips, headers, or banners, create focused stateless widgets under `lib/features/<feature>/presentation/widgets/`.
3. Check `lib/core/utils/constants/` (`IconPath`, `ImagePath`, `LogoPath`) for existing assets, or use Material rounded icons (`Icons.*_rounded`) when icons match vector glyphs in the design.

## Step 3: Implement With Full State Coverage
1. Keep the screen as a `ConsumerWidget` in `lib/features/<feature>/presentation/screens/`.
2. Use `Material` + `InkWell` with matching `borderRadius` on tappable cards/chips so ripples clip accurately.
3. Wrap long text in `Expanded` / `Flexible` and add `overflow: TextOverflow.ellipsis` where appropriate to prevent `RenderFlex` overflows.
4. Implement all states cleanly:
   - Loading state (`CircularProgressIndicator`)
   - Empty state (centered message)
   - Populated state + interactive states (selected/unselected, read/unread, expanded/collapsed with `AnimatedSize`)
   - Error banner/snackbar with retry action if applicable (reference: `NoticeErrorBanner`)

## Step 4: Verify
1. Ensure the route is registered in `lib/routes/app_routes.dart` if it is a new screen.
2. Run `flutter analyze` and confirm zero errors or warnings.
3. Run relevant widget tests (`flutter test`) to verify rendering without overflow or layout exceptions.
