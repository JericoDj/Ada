import 'package:ada/screens/CryptoTrading/CryptoTradingScreen.dart';
import 'package:ada/screens/NavigationBarScreens/AccountScreen.dart';

import 'package:ada/screens/NavigationBarScreens/AiFeaturesScreen.dart';
import 'package:ada/screens/NavigationBarScreens/ChatScreen.dart';
import 'package:ada/screens/NavigationBarScreens/HomeScreen.dart';
import 'package:ada/screens/NavigationBarScreens/NewsScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return Scaffold(
            body: child,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _calculateSelectedIndex(state.uri.toString()),
              onDestinationSelected: (index) {
                switch (index) {
                  case 0:
                    context.go('/');
                    break;
                  case 1:
                    context.go('/chat');
                    break;
                  case 2:
                    context.go('/ai');
                    break;
                  case 3:
                    context.go('/news');
                    break;
                  case 4:
                    context.go('/account');
                    break;
                }
              },
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
                NavigationDestination(icon: Icon(Icons.app_shortcut), label: 'AI'),
                NavigationDestination(icon: Icon(Icons.article_outlined), label: 'News'),
                NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
              ],
            ),
          );
        },
        routes: [
          GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
          GoRoute(path: '/chat', builder: (context, state) => const ChatScreen()),
          GoRoute(path: '/ai', builder: (context, state) => const AiFeaturesScreen()),
          GoRoute(path: '/news', builder: (context, state) => const NewsScreen()),
          GoRoute(path: '/account', builder: (context, state) => const AccountScreen()),
          GoRoute(
            path: '/crypto-trading-bot',
            name: 'crypto-trading-bot',
            builder: (context, state) => const CryptoTradingBotScreen(),
          ),
        ],
      ),
    ],
  );

  static int _calculateSelectedIndex(String location) {
    if (location.startsWith('/chat')) return 1;
    if (location.startsWith('/ai')) return 2;
    if (location.startsWith('/news')) return 3;
    if (location.startsWith('/account')) return 4;
    return 0;
  }
}
