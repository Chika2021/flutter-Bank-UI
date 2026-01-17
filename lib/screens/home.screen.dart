import 'package:flutter/material.dart';
import 'package:projectt/widgets/balance_card.dart';
import 'package:projectt/widgets/quick_actions.dart';
import 'package:projectt/widgets/transactions_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "My Bank",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16), // ✅ spacing
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BalanceCard(),
            const SizedBox(height: 24),
            const QuickActions(),
            const SizedBox(height: 24),
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ✅ ONLY ONE ListView
            Expanded(
              child: ListView(
                children: const [
                  TransactionsTile(
                    title: "Netflix",
                    amount: "- ₦3,200",
                    icon: Icons.movie,
                  ),
                  TransactionsTile(
                    title: "Salary",
                    amount: "+ ₦150,000",
                    icon: Icons.work,
                  ),
                  TransactionsTile(
                    title: "Electricity",
                    amount: "- ₦12,000",
                    icon: Icons.flash_on,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
