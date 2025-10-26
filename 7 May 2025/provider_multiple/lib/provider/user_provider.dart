import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  String _name = 'Guest';
  String get name => _name;

  void login(String name) {
    _name = name;
    notifyListeners();
  }
}
