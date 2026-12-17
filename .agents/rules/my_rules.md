
*** All of these are non-negotiable ***

You must always use:

1. 
"Flutter Riverpod" for state management and riverpod_annotation to generate providers. (Never use any other state management solution.)

2. 
"GoRouter" for route management (Never use Navigator.push, pushNamed, pushReplacement, etc.)

3.
"Dio" for API requests (Never use "http")

4. 
"Freezed" for code generation.

5. 
When generating code, you must always use my custom widgets from the "core/common" folder.

6. 
Do not import logo paths, image paths, or icon paths directly from my assets folder (e.g., assets/logos/10_ms_logo.png) into any screens. Instead, put the paths in separate files, such as logo_paths.dart (static const String appLogo = '$_basePath/10_ms_logo.png';), image_paths.dart (static const String backGroundImage = '$_basePath/background_image.png';), and icon_paths.dart (static const String email = '$_basePath/email.png';)

Also, put the color codes in the app_colors.dart (static const Color primary = Color(0xFF#0891B2);) file, and then use them in the different screens wherever needed.

7. 
Always use my existing theme classes (AppTheme, AppTextTheme, AppBarThemeData, AppElevatedButtonTheme, and AppTextFormFieldTheme). Before choosing colours, analyze all existing screens and use your own colour sense to create professional, consistent Light and Dark Mode themes. Never hardcode colours inside screens or widgets. Define all colours in app_colors.dart and use centralized, theme-aware styling throughout the application.

8. 
Always use a centralized AppSpacing class for padding, margins, and gaps. Never use arbitrary spacing values directly inside screens or widgets. Preserve my existing app_sizer.dart responsiveness using .h, .w, .r, and .sp wherever appropriate.

9. 
Never use manually defined providers. Instead, use riverpod_annotation to generate the providers.

10. 
Never change the "my_rules.md" file because it is more human-readable, and I don't want to change it ever. This file contains my personal instructions.

11. 
Whenever I mention this file, you must always read my other "Markdown(.md)" files to get an excellent understanding immediately.

