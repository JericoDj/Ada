import 'package:flutter/material.dart';

class AiController extends ChangeNotifier {
  List<String> features = [
    "Crypto Trading Bot",
    "Image Generation",
    "Text Summarizer",
    "Code Assistant",
    "Voice to Text",
    "Data Analysis"
  ];

  void selectFeature(String feature) {
    // Placeholder for navigation or logic
    debugPrint("Selected feature: $feature");
  }
}
