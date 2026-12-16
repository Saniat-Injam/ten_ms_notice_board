import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_provider.g.dart';

@riverpod
class LoginController extends _$LoginController {
  late final TextEditingController emailController;

  @override
  void build() {
    emailController = TextEditingController();
    ref.onDispose(emailController.dispose);
  }
}
