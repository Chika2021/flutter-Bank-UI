import 'package:flutter/material.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // _ActionButton()
        _ActionButton(icon: Icons.send, label: "Send"),
        _ActionButton(icon: Icons.download, label: "Receive"),
        _ActionButton(icon: Icons.account_balance, label: "Bills"),
        _ActionButton(icon: Icons.credit_card, label: "Cards"),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});
  

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration:  BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: const [ BoxShadow(
              blurRadius: 10,
              color: Colors.black12,
              offset: Offset(0, 4)
            )]
          ),
          child: Icon(icon,color: Colors.indigo,),
        ),
        SizedBox(height: 8,),
        Text(label)
      ],
    );
  }
}