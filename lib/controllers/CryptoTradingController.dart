// lib/controllers/crypto_trading_controller.dart
import 'package:flutter/material.dart';

class CryptoOrder {
  final String id;
  final String pair;
  final String side; // "BUY" or "SELL"
  final double amount;
  final double price;
  final DateTime timestamp;
  final String status; // e.g., "filled", "pending", "cancelled"

  CryptoOrder({
    required this.id,
    required this.pair,
    required this.side,
    required this.amount,
    required this.price,
    required this.timestamp,
    required this.status,
  });
}
class CryptoTradingController extends ChangeNotifier {
  // Wallet / account state
  bool isConnected = false;
  String? walletAddress;
  double balance = 0.0;
  String selectedPair = "BTC/USDT";

  // Market / UI state
  double marketPrice = 0.0;
  double orderAmount = 0.001;
  double slPerc = 0.5;
  double tpPerc = 1.0;
  bool isBotRunning = false;
  String selectedStrategy = "Grid";
  List<String> strategies = ["Grid", "Mean Reversion", "Momentum", "Custom"];

  // AI trading term state
  String term = "Short"; // Short, Medium, Long

  // Orders & logs
  final List<CryptoOrder> orders = [];
  final List<String> logs = [];

  // ---------- AI Term Methods ----------
  void updateTerm(String newTerm) {
    term = newTerm;
    logs.insert(0, "${DateTime.now()}: AI trading term set to $term");
    notifyListeners();
  }

  // ---------- Methods (placeholders: implement with real APIs) ----------
  Future<void> connectWallet() async {
    await Future.delayed(const Duration(seconds: 1));
    isConnected = true;
    walletAddress = "0xAbc...1234";
    balance = 1250.50;
    logs.insert(0, "${DateTime.now()}: Wallet connected ($walletAddress)");
    notifyListeners();
  }

  Future<void> disconnectWallet() async {
    isConnected = false;
    walletAddress = null;
    balance = 0.0;
    logs.insert(0, "${DateTime.now()}: Wallet disconnected");
    notifyListeners();
  }

  Future<void> fetchMarketPrice() async {
    await Future.delayed(const Duration(milliseconds: 300));
    marketPrice = 60000.0 + (1000 - (DateTime.now().second * 10));
    notifyListeners();
  }

  Future<void> placeOrder(String side) async {
    final order = CryptoOrder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      pair: selectedPair,
      side: side,
      amount: orderAmount,
      price: marketPrice,
      timestamp: DateTime.now(),
      status: "pending",
    );
    orders.insert(0, order);
    logs.insert(0, "${DateTime.now()}: Placed $side ${order.amount} ${selectedPair} @ ${order.price}");
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));
    orders[0] = CryptoOrder(
      id: order.id,
      pair: order.pair,
      side: order.side,
      amount: order.amount,
      price: order.price,
      timestamp: order.timestamp,
      status: "filled",
    );
    logs.insert(0, "${DateTime.now()}: Order ${order.id} filled");
    notifyListeners();
  }

  void startBot() {
    if (!isConnected) {
      logs.insert(0, "${DateTime.now()}: Cannot start bot: wallet not connected");
      notifyListeners();
      return;
    }
    isBotRunning = true;
    logs.insert(0, "${DateTime.now()}: Bot started (strategy: $selectedStrategy)");
    notifyListeners();
  }

  void stopBot() {
    isBotRunning = false;
    logs.insert(0, "${DateTime.now()}: Bot stopped");
    notifyListeners();
  }

  void updateOrderAmount(double val) {
    orderAmount = val;
    notifyListeners();
  }

  void updatePair(String pair) {
    selectedPair = pair;
    notifyListeners();
    fetchMarketPrice();
  }

  void updateStrategy(String strategy) {
    selectedStrategy = strategy;
    notifyListeners();
  }
}
