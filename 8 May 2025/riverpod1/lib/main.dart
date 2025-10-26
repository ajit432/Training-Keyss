import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import './features/home/widgets/name_display.dart';
import 'features/home/home_screen.dart';
import '../../../core/providers/name_provider.dart';




void main() {
  runApp(const ProviderScope(child: MyApp()));
}
// ------------------------------------------------------------------------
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

//----------------------------------------------------------------------------


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar: AppBar(title: Text("Provider<T> On Riverpod ")),
      body: Center(child: NameDisplay()),
    );
  }
}

//---------------------------------------------------
class NameDisplay extends ConsumerWidget {
  const NameDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(nameProvider);

    return Text(
      'Hello, $name!',
      style: const TextStyle(fontSize: 24),
    );
  }
}




//==============================================================================
// Explanation
// ✅ void main()
// This is the entry point of every Dart and Flutter app.
// It's the first function that gets executed when the app starts.

// ✅ runApp(...)
// This function tells Flutter to start building the widget tree.
// It takes a widget (usually your app root widget) and renders it on the screen.

// ✅ ProviderScope(...)
// This comes from Riverpod (flutter_riverpod package).
// It is required when using Riverpod.
// It creates a container to store all providers (like Provider, StateProvider, etc.).
// Without ProviderScope, Riverpod will not work and throw an error.
// 📌 It’s like the "parent container" for all Riverpod providers.