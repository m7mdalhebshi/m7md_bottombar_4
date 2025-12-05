import 'package:flutter/material.dart';

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.account_circle, size: 30, color: Colors.grey),
          SizedBox(height: 20),
          Text('الحساب', style: TextStyle(fontSize: 24, color: Colors.grey)),
        ],
      ),
    );
  }
}
