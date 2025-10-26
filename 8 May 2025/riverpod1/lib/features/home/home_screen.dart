import 'package:flutter/material.dart';
import 'widgets/name_display.dart';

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
