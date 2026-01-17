import 'package:flutter/material.dart';

class TransactionsTile extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  const TransactionsTile({super.key, required this.title, required this.amount, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16)
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.indigo,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: Text(amount),
      ),
    );
  }
}