import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import './quote_provider.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}


//-------------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuoteScreen(),
    );
  }
}


//-------------------------------------------------------------------
class QuoteScreen extends StatelessWidget {
  const QuoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar: AppBar(title: Text("AutoDispose  ")),
      body: QuoteView(),
    );
  }
}


//-------------------------------------------------------------------
class QuoteView extends ConsumerWidget {
  const QuoteView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quoteAsync = ref.watch(quoteProvider); // Watching with autoDispose

    return Center(
      child: quoteAsync.when(
        data: (quote) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('"$quote"', textAlign: TextAlign.center, style: const TextStyle(fontSize: 24)),
            ),
            ElevatedButton(
              onPressed: () => ref.refresh(quoteProvider),
              child: const Text("Fetch New Quote"),
            ),
          ],
        ),
        loading: () => const CircularProgressIndicator(),
        error: (e, _) => Text("Error: $e"),
      ),
    );
  }
}
//-------------------------------------------------------------------


//-------------------------------------------------------------------









