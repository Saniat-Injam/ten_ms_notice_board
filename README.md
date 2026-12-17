# ten_ms_notice_board

A new Flutter project.

## Screenshots

| Splash Screen | Notice Board - Light Loading | Notice Board - Dark Loading | Notice Board - Light | Notice Board - Dark |
| --- | --- | --- | --- | --- |
| ![Splash screen](assets/screenshots/splash.png) | ![Notice board - Light mode loading](assets/screenshots/notices-light-loading.png) | ![Notice board - Dark mode loading](assets/screenshots/notices-dark-loading.png) | ![Notice board - Light mode](assets/screenshots/notices-light.png) | ![Notice board - Dark mode](assets/screenshots/notices-dark.png) |

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.



# installations for riverpod
flutter pub add riverpod_annotation
flutter pub add dev:riverpod_generator
flutter pub add dev:build_runner
dart run build_runner watch

# required import
import 'package:river_annotation/riverpod_annotation.dart'
part current_file_name.g.dart


# example code for readonly provider

class ClassName extends ConsumerWidget {
    
    @override
    Widget build(BuildContext context, WidgetRef ref) {
        // TODO: implement build
    } 
}

@riverpod
ReturnType func(ref) {
 return value;                  
}

 
#  example code for notifier provider
@riverpod
class ClassName extends _$classname{

}



*** ALL PROMPTS ***
1 

 Read through the entire project and create the necessary rules, skills, and workflow Markdown files inside the  .agents folder. Also, add  .agents/  to my  .gitignore file.

The goal is to ensure that whenever I provide an image, you can generate pixel-perfect code that matches the design as closely as possible.

Additionally, whenever I assign a task or present a complex problem, you should be able to understand it quickly and solve it efficiently without wasting time, while strictly maintaining the existing code structure, architecture, coding standards, and design patterns.


2
Read the `assessment_brief.pdf` file and create a `prototype.md` file inside my `.agents` folder so that you have a clear understanding of the project I am going to work on.

3.
Use the `10.ms_app_logo.png` file as my app's brand logo, positioned in the center of the splash screen. Use the `flutter_spinkit` package to display a circular loader at the bottom.

Use your color sense to choose the appropriate SpinKit loader color and scaffold background color. The color palette I am going to use throughout my different screens is:

- `#0891B2`
- `#E6F6FA`
- `#0F2530`
- `#E5484D`

Design the splash screen accordingly, using your color sense to create a visually appealing look.

Finally, navigate to the `notice_board` screen, which I have already created.

[my_rules.md](file;file:///d:/ten_ms_notice_board/.agents/rules/my_rules.md) 


4. 
I don't see anything except the error screen when I start the app. Fix it. I want to see the splash screen first, followed by navigation to the notice board screen.

Fix all the issues perfectly.

5.
Now the app starts, but I don't see the splash screen contents, such as the app logo or the SpinKit spinner. Instead, I see a blank white screen. Fix the issues perfectly.

6.
Now the app starts, but I don't see the splash screen contents, such as the app logo or the SpinKit spinner. Instead, I see a blank white screen. Make sure that I can see the app logo and SpinKit spinner properly.

7.
The problem still persists. If it is caused by the `app_sizer` code, fix that first, but do not compromise responsiveness at all. I must use parameters such as `.h`, `.w`, `.r`, and `.sp` from my responsive file (`app_sizer.dart`).

First, analyze the problem and create a plan before applying the fixes.

8.
Make the splash screen background transition from dark blue to black using a professional-looking gradient. Choose a SpinKit loader color that complements the app logo and creates a visually appealing contrast with the background. Also, increase the logo size slightly to make it more prominent and visually balanced.

Use your own design judgment and color sense to ensure the splash screen looks modern, elegant, and professional.

9.
Remove the box shadow behind the app logo on the splash screen.

10. 

Implement a centralized theme and spacing system throughout the application using my existing, currently unused theme-related code.

### Requirements

1. Reuse and refactor my existing `AppTheme`, `AppTextTheme`, `AppBarThemeData`, `AppElevatedButtonTheme`, `AppTextFormFieldTheme`, and `AppColors` classes. Integrate both text themes into their respective `ThemeData` configurations.
2. Implement complete Light Mode and Dark Mode support using `ThemeData`, `ColorScheme`, and custom theme extensions where appropriate.
3. I haven't provided many colour specifications, so **use your own colour sense to create professional, modern, and visually consistent Light and Dark themes. First, analyze all existing screens to understand the current UI, design language, and colour requirements before choosing the palettes.**
4. Create a centralized `AppSpacing` class for all padding, margins, and gaps. Avoid arbitrary spacing values.
5. Preserve my existing `app_sizer.dart` responsiveness using `.h`, `.w`, `.r`, and `.sp`. Ensure spacing remains responsive.
6. Apply the theme consistently across all screens and custom widgets inside `core/common`. Never hardcode colours inside individual screens or widgets.
7. Maintain my existing Flutter Riverpod, Riverpod Annotation, GoRouter, Dio, and Freezed architecture. Do not introduce alternative solutions.

### Important Instructions
- First analyze the existing screens, project structure, and relevant theme, colour, and responsive files.
- Plan before implementing.
- Reuse existing code wherever possible; avoid unnecessary duplication.
- Do not break existing functionality or responsiveness.

**Goal: A professional, fully centralized, reusable, responsive design system with consistent Light Mode and Dark Mode support.**

[my_rules.md](file;file:///d%3A/ten_ms_notice_board/.agents/rules/my_rules.md) 




11.
Make these screens that look exactly like the uploaded image, ensuring pixel-perfect accuracy. Implement shimmer effects using the `shimmer` package to create skeleton placeholders matching the image. For now, add a fake 5-second delay using a `Duration` object before displaying the actual content.

Match every detail as closely as possible, including font size, font family, width, spacing, colors, padding, margins, and overall layout.

[my_rules.md](file;file:///d%3A/ten_ms_notice_board/.agents/rules/my_rules.md) 


12.
Do not use manually defined providers in the Notice Board provider file. Instead, use `riverpod_annotation` to generate the providers. Fix all related issues properly. Also, check all files for manually defined providers if any and replace them with generated providers.



13.
Implement a fake API using Dio MockAdapter, following all the specified endpoints and response formats I provided. Keep notice read states in memory and persist them in local storage so they survive app restarts. Use the provided fictional notice data and ensure that all loading states, filtering, and read-state updates work correctly. Also, maintain my existing folder structure without making unnecessary structural changes. You must use my existing API service-related files from the `services/api_service` folder instead of creating a separate API service or duplicating existing functionality. Ensure that the implementation integrates properly with my existing architecture.

14. 
Intentionally add a mock delay so that users can understand that the data is being fetched.

15. 
Implement a production-ready localization architecture using `easy_localization` with Riverpod and GoRouter.

1. Maintain my existing project architecture and folder structure.
2. Keep localization Dart files under `lib/core/localization/` and JSON translation files under `assets/translations/`.
3. Support **English (`en`) and Bangla (`bn`)** using `en.json` and `bn.json`.
4. Configure EasyLocalization correctly with `ProviderScope` and `MaterialApp.router`.
5. Use EasyLocalization for locale switching and persistence. Do not use GetX or duplicate locale state in Riverpod.
6. Generate type-safe translation keys; do not maintain keys manually.
7. Support English LTR and Bangla LTR correctly.
8. Implement language switching within my existing Settings feature and design system.
9. Ensure translation keys are synchronized, fallback works correctly, and no user-facing strings are hardcoded.

Follow Flutter, Riverpod, and clean architecture best practices. Avoid unnecessary abstractions, duplicated state, and unnecessary files. Preserve my existing code quality and folder structure.

[my_rules.md](file;file:///d%3A/ten_ms_notice_board/.agents/rules/my_rules.md) 


*** My Vision ***

# What I Would Do With More Time

If I had more time to work on this EdTech project, I would focus on expanding its functionality, improving the user experience, and making the application more scalable and feature-rich.

### 1. Complete Application Development and API Integration

I would complete the remaining application features, integrate all necessary APIs, and ensure that every module works seamlessly. I would also focus on improving application architecture, performance, error handling, and maintainability.

### 2. Instructor-Student Communication

I would implement an integrated communication system featuring:

- **Real-time messaging:** Using Socket.IO or WebSockets.
- **Audio and video calling:** Using WebRTC.

This would allow students to communicate directly with instructors without relying on external platforms.

### 3. Scalable Live Classes

I would introduce an integrated live-class system that supports hundreds of students simultaneously.

- **Live streaming:** Using WebRTC with an SFU architecture.
- **SFU infrastructure:** Using self-hosted LiveKit.
- **Real-time interaction:** Using Socket.IO or WebSockets for live comments, questions, and feedback.

This would allow students to attend and participate in live classes directly within the application without depending on Zoom or Google Meet.

### 4. AI-Powered Mock Interviews and Assessment

I would explore AI-powered mock interviews where students can practice answering questions through real-time voice interactions. The system could evaluate their responses, provide constructive feedback, identify weaknesses, and recommend relevant learning materials.

### 5. Course Subscription and Payment Integration

I would integrate a flexible payment system that allows students to purchase individual courses, subscribe to learning packages, and access premium features such as live classes. I also have professional experience integrating Stripe for international clients.

### 6. Self-Hosted WebRTC Infrastructure and Cost Optimization

Rather than relying on expensive managed communication services such as ZEGOCLOUD or Agora, I would implement a self-hosted WebRTC solution using LiveKit and SFU architecture.

This would provide greater control over the infrastructure and help reduce recurring third-party service costs as the platform scales. I would also configure STUN/TURN servers and manage bandwidth, deployment, and monitoring.

### 7. Google Maps Integration

I would integrate Google Maps to help students and parents locate 10-Minute school branches, explore nearby locations, and get directions directly from the application.

### Conclusion

My vision would be to transform this project into a complete digital learning platform where students can access courses, communicate with instructors, attend live classes, practice AI-powered interviews, and access educational services from a single application.

I would prioritize building a scalable, cost-efficient, and student-focused platform that combines traditional learning with modern communication and AI technologies.