import 'package:daily_news/app/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/auth/auth_controller.dart';
import '../../core/theme/theme_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Daily News'),
        actions: [
          IconButton(
            onPressed: themeController.toggleTheme,
            icon: Icon(Icons.brightness_6),
          ),
          IconButton(
            onPressed: () async {
              await Get.find<AuthController>().logout();
              Get.offAllNamed(AppRoutes.login);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(child: Text('App bootstarp')),
    );
  }
}
