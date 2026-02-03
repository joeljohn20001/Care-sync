import 'package:flutter/foundation.dart';
import 'package:untitled/database/DataManager.dart';

enum AuthStatus { notRegistered, loggedIn, registered }

class AuthService {
  // Use ValueNotifier to notify about auth state changes
  final ValueNotifier<AuthStatus> _isLoggedIn =
      ValueNotifier<AuthStatus>(AuthStatus.notRegistered);

  ValueNotifier<AuthStatus> get isLoggedIn => _isLoggedIn;

  // Check if a user is logged in (e.g., token exists)
  Future<void> checkLoginStatus() async {
    _isLoggedIn.value = await DataManager().isLoggedIn();
  }

  // Example login method
  Future<void> login(String username, String password) async {
    int isLogin = await DataManager().loginUser(username, password);
    if (isLogin == 1) {
      _isLoggedIn.value = AuthStatus.loggedIn;
    } else {
      _isLoggedIn.value = AuthStatus.registered;
    }
  }

  Future<void> register(String username, String password, String email) async {
    await DataManager().registerUser(username, password, email);
    _isLoggedIn.value = AuthStatus.registered;
  }

  // Example logout method
  Future<void> logout() async {}
}
