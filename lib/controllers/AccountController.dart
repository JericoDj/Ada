import 'package:flutter/material.dart';

class AccountController extends ChangeNotifier {
  String username = "John Doe";
  String email = "john@example.com";

  void logout() {
    debugPrint("User logged out");
  }
}
