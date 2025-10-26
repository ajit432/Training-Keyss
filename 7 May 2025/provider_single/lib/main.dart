import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/counter_provider.dart';
import 'screens/counter_screen.dart';
import 'screens/CounterScreen2.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterProvider(), // ✅ Single Provider
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen2(),
    );
  }
}
