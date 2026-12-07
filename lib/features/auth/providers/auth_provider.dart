import 'package:flutter/foundation.dart';
import 'package:realtime_local_notif/core/enums/user_role.dart';

class AuthProvider extends ChangeNotifier {
  String _userName = '';
  UserRole _role = UserRole.sender;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;

  String get userName => _userName;
  UserRole get role => _role;
  bool get isSender => _role == UserRole.sender;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setRole(UserRole newRole) {
    if (_role == newRole) return;
    _role = newRole;
    _errorMessage = null;
    notifyListeners();
  }

  bool login(String rawName) {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final trimmedName = rawName.trim();
    if (trimmedName.isEmpty) {
      _isLoading = false;
      _errorMessage = 'Nama tidak boleh kosong';
      notifyListeners();
      return false;
    }

    _userName = trimmedName;
    _isLoggedIn = true;
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
    return true;
  }

  void logout() {
    _userName = '';
    _role = UserRole.sender;
    _isLoggedIn = false;
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }
}
