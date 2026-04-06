// File: lib/main.dart
import 'package:flutter/material.dart';
import 'package:projek_trlp_tutorial/stateful_widget_demo.dart';
import 'stateless_widget_demo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Widget',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const StatefulWidgetDemo(),
    );
  }
}