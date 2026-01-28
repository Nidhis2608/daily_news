import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'app/app.dart';
import 'core/auth/auth_controller.dart';
import 'core/services/auth_service.dart';
import 'core/theme/theme_controller.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ThemeController(), permanent: true);
  Get.put(AuthService(), permanent: true);
  Get.put(AuthController(Get.find()), permanent: true);
  runApp(const App());
}
