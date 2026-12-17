---
trigger: always_on
description: Visual fidelity and UI implementation rules for generating pixel-perfect Flutter code from design images.
---

# Pixel-Perfect UI Implementation Rules

## Reference & Scaling
- `AppSizer` (`lib/core/utils/constants/app_sizer.dart`) uses a **`390 x 844`** Figma baseline (`kFigmaDesignWidth = 390`, `kFigmaDesignHeight = 844`) with `.w`, `.h`, `.r`, `.sp`, `.sw`, `.sh`.
- Use `.w`, `.h`, `.r`, `.sp` consistently when building responsive layouts with `AppSizer`, OR exact logical `double` values when matching `notice_board`-style fixed-pixel cards/chips—never mix arbitrary `getWidth`/`getHeight` (from `app_sizes.dart`) with `AppSizer` in the same screen.

## Typography
- **Important**: `AppTheme` (`lib/core/utils/theme/theme.dart`) sets `GoogleFonts.smoochSans()` as the global default `fontFamily`, while `core/common/widgets/` (`CustomText`, `CustomSubmitButton`, `CustomTextFormField`) and `features/notice_board/` explicitly use **`GoogleFonts.inter(...)`**.
- When matching modern UI designs (clean sans-serif), always specify `GoogleFonts.inter(...)` (or the exact font shown in the design) explicitly on `Text` / `TextStyle` so `smoochSans` does not leak in.
- Match `fontSize`, `fontWeight` (`w400`, `w500`, `w600`, `w700`), `height` (line height ratio), `letterSpacing`, and `color` precisely.

## Colors, Surfaces & Borders
- `AppTheme.lightTheme` sets `scaffoldBackgroundColor: Colors.white`.
- Match exact hex colors from the design or `AppColors` (`lib/core/utils/constants/app_colors.dart`).
- For outlined cards and chips, use `Material` + `ShapeDecoration` / `RoundedRectangleBorder` / `StadiumBorder` with explicit `BorderSide(color: ..., width: 1)` and matching `InkWell(borderRadius: ...)` so tap ripples clip cleanly to the card/chip shape.

## Layout & Interactive Polish
- Wrap top-level screens in `Scaffold` + `SafeArea` (unless full-bleed background is intended).
- Always handle all visual states:
  - **Loading**: centered `CircularProgressIndicator` with brand/accent color.
  - **Empty**: centered muted message.
  - **Error**: floating/bottom banner or snackbar with retry action (`NoticeErrorBanner` pattern).
  - **Text overflow**: guard single-line titles/labels with `maxLines` + `TextOverflow.ellipsis` and `Expanded`/`Flexible` inside `Row`s.
  - **Scrollability**: use `ListView` / `SingleChildScrollView` so smaller viewports never hit `RenderFlex overflowed`.
- Use `AnimatedSize` / `AnimatedContainer` for smooth expand/collapse or state transitions (reference: `NoticeCard` in `lib/features/notice_board/presentation/widgets/notice_card.dart`).
