import 'package:flutter/material.dart';

class CustomTextCard extends StatelessWidget {
  final String text1; // <-- Step 1: create a variable to hold the string

  const CustomTextCard({
    super.key,
    required this.text1, // <-- Step 2: accept the string in constructor
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          text1, // <-- Step 3: use the passed string here
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
