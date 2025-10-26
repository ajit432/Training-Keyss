import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue, // AppBar background
          title: Text('Simple Icon'),
          actions: [
            Icon(
              Icons.abc,
              color: Colors.white, // Make icon visible on dark AppBar
            ),
            Icon(
              Icons.accessibility_new,
              color: Colors.white, // Make icon visible on dark AppBar
            ),

            Icon(
              Icons.add_a_photo_outlined,
              color: Colors.white, // Make icon visible on dark AppBar
            ),





          ],
        ),
        body: Center(
          child: Text('Hello!'),
        ),
      ),
    );
  }
}
