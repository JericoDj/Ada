import 'package:ada/utils/Colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_routes.dart';
import 'controllers/AccountController.dart';
import 'controllers/AiController.dart';
import 'controllers/ChatController.dart';
import 'controllers/CryptoTradingController.dart';
import 'controllers/HomeController.dart';
import 'controllers/NewsController.dart';

void main() {
  runApp(const AdaApp());
}

class AdaApp extends StatelessWidget {
  const AdaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeController()),
        ChangeNotifierProvider(create: (_) => ChatController()),
        ChangeNotifierProvider(create: (_) => AiController()),
        ChangeNotifierProvider(create: (_) => NewsController()),
        ChangeNotifierProvider(create: (_) => AccountController()),
        ChangeNotifierProvider(create: (_) => CryptoTradingController()),
      ],
      child: MaterialApp.router(
        title: 'Ada AI',


      theme: ThemeData(
      useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: MyColors.primary, // your custom primary
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: MyColors.background,
        cardColor: MyColors.cardBackground,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: MyColors.textPrimary),
          bodyMedium: TextStyle(color: MyColors.textSecondary),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: MyColors.primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),

      routerConfig: AppRouter.router,
      ),
    );
  }
}
