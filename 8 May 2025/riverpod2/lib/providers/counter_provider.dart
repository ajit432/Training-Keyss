import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A StateProvider that holds an integer (the counter).
final counterProvider = StateProvider<int>((ref) => 0);
