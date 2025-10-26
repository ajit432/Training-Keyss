import 'package:flutter/material.dart';
import './counter_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope( // ✅ MUST wrap your app here
      child: MyApp(),
    ),
  );
}

//------------------------------------------------------------------------

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}


//------------------------------------------------------------------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar: AppBar(title: Text("StateNotifierProvider  ")),
      body: Center(child: CounterDisplay()),
    );
  }
}


//------------------------------------------------------------------------
class CounterDisplay extends ConsumerWidget {
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider); // watch current state

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Count: $count", style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => ref.read(counterProvider.notifier).increment(),
          child: const Text("Increment"),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () => ref.read(counterProvider.notifier).reset(),
          child: const Text("Reset"),
        ),
      ],
    );
  }
}



//------------------------------------------------------------------------




