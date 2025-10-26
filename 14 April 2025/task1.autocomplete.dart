import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AutoCompleteExample(),
    );
  }
}

class AutoCompleteExample extends StatelessWidget {
  final List<String> fruitList = [
    'Apple',
    'Banana',
    'Orange',
    'Mango',
    'Pineapple',
    'Grapes',
    'Watermelon',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Autocomplete Example')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Autocomplete<String>(
          // Required: This builds the options based on user input
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text == '') {
              return const Iterable<String>.empty(); // no input = no suggestions
            }
            return fruitList.where((String option) {
              return option.toLowerCase().contains(
                    textEditingValue.text.toLowerCase(),
                  );
            });
          },
          // Optional: What happens when user selects an option
          onSelected: (String selection) {
            print('User selected: $selection');
          },
        ),
      ),
    );
  }
}
