import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample_task/features/market_dashboard_feature/data/model/dashboard_model.dart';

import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_state.dart';

class BuyPositionPopup {
  static void showBuyDialog(BuildContext context, DashboardModel stock) {
    final controller = TextEditingController();
    final double? entryPrice = stock.currentPrice;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Buy ${stock.symbol}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Entry Price: ₹ $entryPrice",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 6),
              BlocBuilder<DashboardBloc, DashboardState>(
                builder: (context, state) {
                  if (state is DashboardStockState) {
                    final updatedStock = state.stocks.firstWhere(
                      (s) => s.symbol == stock.symbol,
                    );

                    return Text(
                      "Current Price: ₹ ${updatedStock.currentPrice}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ],
          ),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Enter Quantity"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final qty = int.tryParse(controller.text) ?? 0;

                if (qty <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Enter valid quantity"),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Success"),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text("Confirm"),
            ),
          ],
        );
      },
    );
  }
}
