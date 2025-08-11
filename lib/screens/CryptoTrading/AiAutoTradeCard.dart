// lib/widgets/ai_auto_trade_card.dart
import 'package:flutter/material.dart';
import '../../utils/Colors.dart';


class AiAutoTradeCard extends StatelessWidget {
  final String term;
  final bool isBotRunning;
  final ValueChanged<String> onTermChanged;
  final VoidCallback onStartBot;
  final VoidCallback onStopBot;

  const AiAutoTradeCard({
    super.key,
    required this.term,
    required this.isBotRunning,
    required this.onTermChanged,
    required this.onStartBot,
    required this.onStopBot,
  });

  @override
  Widget build(BuildContext context) {
    final terms = ["Short", "Medium", "Long"];

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "🤖 AI Trading Mode",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            const Text("Select trading term:"),
            const SizedBox(height: 8),
            ToggleButtons(
              isSelected: terms.map((t) => t == term).toList(),
              onPressed: (index) {
                onTermChanged(terms[index]);
              },
              borderRadius: BorderRadius.circular(8),
              selectedColor: Colors.white,
              fillColor: MyColors.primary,
              color: MyColors.textSecondary,
              children: terms
                  .map((t) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(t),
              ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: isBotRunning ? onStopBot : onStartBot,
                icon: Icon(isBotRunning ? Icons.stop : Icons.play_arrow),
                label: Text(isBotRunning ? "Stop Trading" : "Start Trading"),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  isBotRunning ? Colors.red.shade200  : MyColors.primaryLight,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                "Status: ${isBotRunning ? "Running" : "Stopped"}",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: isBotRunning
                      ? MyColors.success
                      : MyColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
