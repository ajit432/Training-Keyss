import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Simulate an async operation that fetches a username
Future<String> fetchUsername() async {
  await Future.delayed(const Duration(seconds: 7));
  return "Ajit Kumar";
}

/// Define the FutureProvider
final userProvider = FutureProvider<String>((ref) async {
  return await fetchUsername();
});
