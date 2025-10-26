import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Emits a new value every second (like a timer)
Stream<int> timerStream() async* {
  int counter = 0;
  while (true) {
    await Future.delayed(const Duration(seconds: 4));
    yield counter++;
  }
}

/// A StreamProvider that listens to timerStream
final timerProvider = StreamProvider<int>((ref) {
  return timerStream();
});










//--------------------------------------------------------------------------
// | Concept          | Purpose                                   |
// | ---------------- | ----------------------------------------- |
// | `Stream<int>`    | Emits a new int every second              |
// | `StreamProvider` | Watches and rebuilds on every update      |
// | `ref.watch(...)` | Triggers rebuild when stream emits        |
// | `.when(...)`     | Handles UI for `loading`, `data`, `error` |
