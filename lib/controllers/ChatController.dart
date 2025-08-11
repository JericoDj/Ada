import 'package:flutter/material.dart';

class ChatController extends ChangeNotifier {
  final TextEditingController textController = TextEditingController();
  final List<String> messages = [];

  void sendMessage() {
    if (textController.text.isNotEmpty) {
      messages.add(textController.text);
      textController.clear();
      notifyListeners();
    }
  }
}
