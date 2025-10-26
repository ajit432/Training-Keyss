import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import './user_provider.dart';


void main() {
  runApp( ProviderScope(child: MyApp()));
}
//ProviderScope use
//----------------------------------------------------------------------------------------------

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

//-------------------------------------------------------------------------------------------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FutureProvider Riverpod")),
      body: Center(child: UserDisplay()),
    );
  }
}

//----------------------------------------------------------------

class UserDisplay extends ConsumerWidget {
  const UserDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProvider);
//WidgetRef ref, final userAsync = ref.watch(userProvider);
    return userAsync.when(
      data: (name) => Text('Hello, $name!', style: const TextStyle(fontSize: 24)),
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error: $e'),
    );
  }
}





