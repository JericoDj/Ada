// lib/screens/crypto_trading_bot_screen.dart
import 'package:ada/screens/CryptoTrading/AiAutoTradeCard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/CryptoTradingController.dart';
import '../../utils/Colors.dart';

class CryptoTradingBotScreen extends StatelessWidget {
  const CryptoTradingBotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CryptoTradingController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Crypto Trading Bot"),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: ctrl.isConnected ? "Disconnect wallet" : "Connect wallet",
            onPressed: () {
              if (ctrl.isConnected) {
                ctrl.disconnectWallet();
              } else {
                ctrl.connectWallet();
              }
            },
            icon: Icon(ctrl.isConnected ? Icons.link_off : Icons.link),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await ctrl.fetchMarketPrice();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                AiAutoTradeCard(
                  term: ctrl.term,
                  isBotRunning: ctrl.isBotRunning,
                  onTermChanged: (value) => ctrl.updateTerm(value),
                  onStartBot: ctrl.startBot,
                  onStopBot: ctrl.stopBot,
                ),
                // Wallet + Balance Card
                _walletCard(ctrl),

                const SizedBox(height: 12),

                // Market Card
                _marketCard(context, ctrl),

                const SizedBox(height: 12),

                // Quick Trade Card
                _quickTradeCard(context, ctrl),

                const SizedBox(height: 12),

                // Bot Controls
                _botControlCard(ctrl),

                const SizedBox(height: 12),

                // Recent Orders
                _ordersCard(ctrl),

                const SizedBox(height: 12),

                // Logs
                _logsCard(ctrl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _walletCard(CryptoTradingController ctrl) {
    return Card(
      color: MyColors.cardBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: MyColors.primaryLight,
              child: Icon(Icons.account_balance_wallet, color: MyColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ctrl.isConnected ? "Connected" : "Wallet",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    ctrl.isConnected ? ctrl.walletAddress ?? "" : "Not connected",
                    style: TextStyle(color: MyColors.textSecondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("Balance", style: TextStyle(color: MyColors.textSecondary)),
                const SizedBox(height: 6),
                Text("\$${ctrl.balance.toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }



  Widget _marketCard(BuildContext context, CryptoTradingController ctrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pair selector + price
            Row(
              children: [
                DropdownButton<String>(
                  value: ctrl.selectedPair,
                  items: <String>['BTC/USDT', 'ETH/USDT', 'SOL/USDT', 'BNB/USDT']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) ctrl.updatePair(value);
                  },
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text("Market Price", style: TextStyle(fontSize: 12)),
                    const SizedBox(height: 6),
                    Text(
                      ctrl.marketPrice == 0.0 ? "—" : "\$${ctrl.marketPrice.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () => ctrl.fetchMarketPrice(),
                    icon: const Icon(
                        color: MyColors.primaryLight,
                        Icons.refresh),
                    label: const Text(
                        style: TextStyle(
                          color: MyColors.primaryLight,
                        ),
                        "Refresh"),
                    style: ElevatedButton.styleFrom(backgroundColor: MyColors.primary),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: ctrl.isConnected ? () => ctrl.placeOrder("BUY") : null,
                    icon: const Icon(Icons.arrow_upward),
                    label: const Text("Buy Market"),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: ctrl.isConnected ? () => ctrl.placeOrder("SELL") : null,
                    icon: const Icon(Icons.arrow_downward),
                    label: const Text("Sell Market"),
                    style: ElevatedButton.styleFrom(backgroundColor: MyColors.accentOrange),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickTradeCard(BuildContext context, CryptoTradingController ctrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Quick Trade", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      TextFormField(
                        initialValue: ctrl.orderAmount.toString(),
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: "Amount"),
                        onChanged: (v) {
                          final parsed = double.tryParse(v) ?? ctrl.orderAmount;
                          ctrl.updateOrderAmount(parsed);
                        },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: ctrl.isConnected ? () => ctrl.placeOrder("BUY") : null,
                              child: const Text("Buy"),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: ctrl.isConnected ? () => ctrl.placeOrder("SELL") : null,
                              child: const Text("Sell"),
                              style: ElevatedButton.styleFrom(backgroundColor: MyColors.accentOrange),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("SL %"),
                      Slider(
                        min: 0,
                        max: 10,
                        divisions: 20,
                        value: ctrl.slPerc,
                        onChanged: (v) {
                          ctrl.slPerc = v;
                          ctrl.notifyListeners();
                        },
                      ),
                      const Text("TP %"),
                      Slider(
                        min: 0,
                        max: 20,
                        divisions: 20,
                        value: ctrl.tpPerc,
                        onChanged: (v) {
                          ctrl.tpPerc = v;
                          ctrl.notifyListeners();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _botControlCard(CryptoTradingController ctrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Bot Controls",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const Text("Strategy:"),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: ctrl.selectedStrategy,
                    items: ctrl.strategies
                        .map((s) => DropdownMenuItem(
                      value: s,
                      child: Text(s),
                    ))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) ctrl.updateStrategy(v);
                    },
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed:
                    ctrl.isBotRunning ? ctrl.stopBot : ctrl.startBot,
                    icon: Icon(
                      ctrl.isBotRunning ? Icons.stop : Icons.play_arrow,
                      color: MyColors.primaryLight,
                    ),
                    label: Text(
                      ctrl.isBotRunning ? "Stop Bot" : "Start Bot",
                      style: TextStyle(
                        color: MyColors.primaryLight,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ctrl.isBotRunning
                          ? Colors.redAccent
                          : MyColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Status: ${ctrl.isBotRunning ? "Running" : "Stopped"}",
              style: TextStyle(
                color: ctrl.isBotRunning
                    ? MyColors.success
                    : MyColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ordersCard(CryptoTradingController ctrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Recent Orders", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (ctrl.orders.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Center(child: Text("No orders yet")),
              )
            else
              Column(
                children: ctrl.orders.take(5).map((o) {
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text("${o.side} ${o.amount} ${o.pair}"),
                    subtitle: Text("${o.status} • ${o.price.toStringAsFixed(2)}"),
                    trailing: Text("${o.timestamp.hour}:${o.timestamp.minute.toString().padLeft(2,'0')}"),
                  );
                }).toList(),
              )
          ],
        ),
      ),
    );
  }

  Widget _logsCard(CryptoTradingController ctrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Activity Logs", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (ctrl.logs.isEmpty)
            const Text("No logs yet")
          else
            SizedBox(
              height: 140,
              child: ListView.builder(
                itemCount: ctrl.logs.length,
                itemBuilder: (context, idx) {
                  return Text(
                    ctrl.logs[idx],
                    style: const TextStyle(fontSize: 12),
                  );
                },
              ),
            ),
        ]),
      ),
    );
  }
}
