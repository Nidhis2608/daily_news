import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' hide ThemeData;

import '../core/theme/theme_controller.dart';
import 'app_pages.dart';
import 'app_routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(
      () => ShadcnApp(
        themeMode: themeController.lightTheme,
        theme: ThemeData(),
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeController.lightTheme,
          darkTheme: themeController.darkTheme,
          themeMode: themeController.themeMode,
          initialRoute: AppRoutes.home,
          getPages: AppPages.pages,
        ),
      ),
    );
  }
}
