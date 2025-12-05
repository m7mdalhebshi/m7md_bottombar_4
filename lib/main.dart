import 'package:flutter/material.dart';
import 'package:m7md_bottombar_4/Index.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Index(),
    );
  }
}
