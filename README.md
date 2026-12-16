# ten_ms_notice_board

A new Flutter project.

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

