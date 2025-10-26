import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import './providers/counter_provider.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
  // ProviderScope use for riverpod 1
}
//------------------------------------------------------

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
//---------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar: AppBar(title: Text("StateProvider ")),
      body: Center(
          child: CounterDisplay(),
      ),
    );
  }
}

//-------------------------------------------------


class CounterDisplay extends ConsumerWidget {
  // Consumer use 2
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // WidgetRef ref use  3
    final count = ref.watch(counterProvider); // Watch the counter value
    print(count); // e.g., prints the current state

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Count: $count', style: const TextStyle(fontSize: 32)),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            ref.read(counterProvider.notifier).state++; // Update state
          },
          child: const Text("Increment"),
        ),
      ],
    );
  }
}





// ====================== Explanation ======================================
// ✅ 1. ref.watch(counterProvider);
// 🔍 What it means:
// ref is a special object passed to widgets like ConsumerWidget or Consumer.
// watch() tells the widget to listen to the provider.
// counterProvider is a StateProvider<int>.
// This returns the current value stored in the provider (e.g., 0, 1, 2, ...).
//
// 📌 Purpose:
// It triggers a widget rebuild every time the value of counterProvider changes.

// ✅ 2. ref.read(counterProvider.notifier).state++;
// 🔍 What it means:
// ref.read() is used to access a provider without listening to changes (no rebuild).
// .notifier gets the StateController<int> behind the StateProvider<int>.
// .state++ reads the current state, increments it by 1, and writes the new state.
//
// So this line increases the counter value by 1.

