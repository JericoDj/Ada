import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  String welcomeMessage = "Welcome to Ada AI!";

  void updateMessage(String message) {
    welcomeMessage = message;
    notifyListeners();
  }
}
