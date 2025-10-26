import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import './counter_notifier.dart';

void main() {
  runApp(
    const ProviderScope(child: MyApp()), // Required for Riverpod
  );
}
//-----------------------------------------------------------------

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("Build Start Here ----------------------------------------");
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}


//-----------------------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar: AppBar(title: Text("ChangeNotifierProvider  ")),
      body: Center(child: CounterDisplay()),
    );
  }
}



//-----------------------------------------------------------------
class CounterDisplay extends ConsumerWidget {
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    print("Only Counter Build is strted *******************************************************");
    final counter = ref.watch(counterProvider); // Listen to state

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Count: ${counter.count}", style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => counter.increment(),
          child: const Text("Increment"),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () => counter.reset(),
          child: const Text("Reset"),
        ),
      ],
    );
  }
}








//-----------------------------------------------------------------



















