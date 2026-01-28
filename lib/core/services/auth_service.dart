class AuthService {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future<void> login() async {
    await Future.delayed(Duration(milliseconds: 500));
    _isLoggedIn = true;
  }

  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: 300));
    _isLoggedIn = false;
  }
}
