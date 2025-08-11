import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/AccountController.dart';


class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accountController = Provider.of<AccountController>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/avatar_placeholder.png'),
            ),
            const SizedBox(height: 16),
            Text(
              accountController.username,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(accountController.email),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: accountController.logout,
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
