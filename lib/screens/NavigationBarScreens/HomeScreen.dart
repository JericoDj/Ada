import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/HomeController.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Provider.of<HomeController>(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(homeController.welcomeMessage,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              homeController.updateMessage("You pressed the Home button!");
            },
            child: const Text("Change Message"),
          ),
        ],
      ),
    );
  }
}
