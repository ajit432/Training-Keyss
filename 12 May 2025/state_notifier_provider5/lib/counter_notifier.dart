import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Step 1: Create the Notifier class
class CounterNotifier extends StateNotifier<int> {
  CounterNotifier() : super(0); // initial state = 0

  void increment() => state++;
  void reset() => state = 0;
}

/// Step 2: Create the StateNotifierProvider
final counterProvider = StateNotifierProvider<CounterNotifier, int>((ref) {
  return CounterNotifier();
});
