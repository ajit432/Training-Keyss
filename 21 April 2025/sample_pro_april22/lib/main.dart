import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}

// 1️⃣ The ChangeNotifier class
class CounterProvider with ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increase() {
    _count++;
    notifyListeners(); // 🔔 Notify UI
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

// 2️⃣ The main app
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    );
  }
}

// 3️⃣ The screen
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('ChangeNotifier in 1 File')),
      body: Center(
        child: Text('Counter: $counter', style: const TextStyle(fontSize: 30)),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().increase();
            },
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().reset();
            },
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
