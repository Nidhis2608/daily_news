import 'package:get/get.dart';

import '../pages/home/home_page.dart';
import '../pages/login/login_page.dart';
import 'app_middleware.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => LoginPage()),
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
