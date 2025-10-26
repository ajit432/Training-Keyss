import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/// This provider fetches a quote and is auto-disposed when the screen is popped
final quoteProvider = FutureProvider.autoDispose<String>((ref) async {
  final response = await http.get(Uri.parse('https://api.quotable.io/random'));
  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return data['content'];
  } else {
    throw Exception("Failed to load quote");
  }
});
