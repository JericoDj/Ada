import 'package:flutter/material.dart';

class NewsController extends ChangeNotifier {
  List<Map<String, String>> articles = [
    {"title": "AI Breakthrough in 2025", "summary": "A new AI model surpasses human reasoning."},
    {"title": "Robotics in Healthcare", "summary": "Robots are now assisting surgeries worldwide."}
  ];

  void openArticle(Map<String, String> article) {
    debugPrint("Opening article: ${article['title']}");
  }
}
