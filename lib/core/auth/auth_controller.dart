import 'package:get/get.dart';

import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService;

  AuthController(this._authService);

  final isLoggedIn = false.obs;

  @override
  void onInit() {
    isLoggedIn.value = _authService.isLoggedIn;
    super.onInit();
  }

  Future<void> login() async {
    await _authService.login();
    isLoggedIn.value = true;
  }

  Future<void> logout() async {
    await _authService.logout();
    isLoggedIn.value = false;
  }
}
