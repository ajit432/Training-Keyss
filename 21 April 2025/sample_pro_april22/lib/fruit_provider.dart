import 'package:flutter/material.dart';

class FruitProvider with ChangeNotifier {
  List<String> _fruits = ['Apple', 'Banana'];

  List<String> get fruits => _fruits;

  void addFruit(String fruit) {
    _fruits.add(fruit);
    notifyListeners(); // Update UI
  }

  void resetFruits() {
    _fruits = ['Apple', 'Banana'];
    notifyListeners();
  }
}
