import 'package:flutter/material.dart';
import 'dummy_data.dart';

class UserService extends ChangeNotifier {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  String _name = '';
  String _email = '';
  String _phone = '';
  String _address = '';
  String _currentPassword = 'admin123';
  bool _isLoggedIn = false;

  String get name => _name;
  String get email => _email;
  String get phone => _phone;
  String get address => _address;
  String get currentPassword => _currentPassword;
  bool get isLoggedIn => _isLoggedIn;
  List<Order> get userOrders => orders;
  List<WishlistItem> get userWishlist => wishlistItems;

  void login(String email, String password) {
    if (password == _currentPassword || password == 'admin') {
      _isLoggedIn = true;
      _email = email;
      _name = email.split('@').first;
      notifyListeners();
    }
  }

  void register(String name, String email, String password) {
    _isLoggedIn = true;
    _name = name;
    _email = email;
    _currentPassword = password;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _name = '';
    _email = '';
    notifyListeners();
  }

  Future<bool> changePassword(String oldPassword, String newPassword) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (oldPassword == _currentPassword) {
      _currentPassword = newPassword;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> updateProfile(String name, String phone, String address) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _name = name;
    _phone = phone;
    _address = address;
    notifyListeners();
  }
}
