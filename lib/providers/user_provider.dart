import 'package:flutter/foundation.dart';
import '../models/app_user.dart';

/// Centralized state management for user authentication.
/// Provides user role info to the widget tree via [ChangeNotifier].
class UserProvider extends ChangeNotifier {
  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null && !_currentUser!.isGuest;
  bool get isCompany => _currentUser?.isCompany ?? false;
  bool get isGuest => _currentUser?.isGuest ?? false;
  bool get canAccessDashboard => _currentUser?.canAccessDashboard ?? false;

  void login(AppUser user) {
    _currentUser = user;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void setGuestMode() {
    _currentUser = const AppUser(
      id: 'guest',
      name: 'Guest',
      phone: '',
      role: UserRole.guest,
    );
    notifyListeners();
  }
}
