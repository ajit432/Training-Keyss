import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/name_provider.dart';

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
