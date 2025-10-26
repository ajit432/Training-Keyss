import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: CrossFadeExample()));
}

class CrossFadeExample extends StatefulWidget {
  @override
  _CrossFadeExampleState createState() => _CrossFadeExampleState();
}

class _CrossFadeExampleState extends State<CrossFadeExample> {
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AnimatedCrossFade Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedCrossFade(
              firstChild: Container(
                width: 200,
                height: 200,
                color: Colors.blue,
                child: Center(child: Text('First')),
              ),
              secondChild: Container(
                width: 200,
                height: 200,
                color: Colors.red,
                child: Center(child: Text('Second')),
              ),
              crossFadeState: _showFirst
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: Duration(seconds: 1),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Switch View"),
              onPressed: () {
                setState(() {
                  _showFirst = !_showFirst; // Toggle between first and second
                });
              },
            )
          ],
        ),
      ),
    );
  }
}
