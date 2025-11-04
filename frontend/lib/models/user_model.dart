import 'package:flutter/material.dart';

class UserModel with ChangeNotifier {
  String _email = "demo@example.com";
  String _subscriptionTier = "free";
  int _credits = 10;
  bool _isLoggedIn = true;

  String get email => _email;
  String get subscriptionTier => _subscriptionTier;
  int get credits => _credits;
  bool get isLoggedIn => _isLoggedIn;

  void updateCredits(int newCredits) {
    _credits = newCredits;
    notifyListeners();
  }

  void updateSubscription(String tier) {
    _subscriptionTier = tier;
    notifyListeners();
  }

  void login(String email) {
    _email = email;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
