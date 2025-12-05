import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings_applications, size: 30, color: Colors.grey),
          SizedBox(height: 20),
          Text('الاعدادات', style: TextStyle(fontSize: 24, color: Colors.grey)),
        ],
      ),
    );
  }
}
