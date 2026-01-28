import 'package:daily_news/app/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/auth/auth_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await authController.login();
            Get.offAllNamed(AppRoutes.home);
          },
          child: Text('Login'),
        ),
      ),
    );
  }
}
