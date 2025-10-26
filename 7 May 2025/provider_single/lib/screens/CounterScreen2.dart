import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/counter_provider.dart';

class CounterScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print("------------------");
    print("🔁 WHOLE SCREEN BUILD"); // Will print once

    return Scaffold(
      appBar: AppBar(title: Text("Single Provider version 2")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter Value:', style: TextStyle(fontSize: 24)),

            /// ✅ Only this widget will rebuild
            Consumer<CounterProvider>(
              builder: (context, counter, child) {
                print("🔁 ONLY COUNTER TEXT REBUILT"); // Will print every time count changes
                return Text(
                  '${counter.count}',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<CounterProvider>(context, listen: false).increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
