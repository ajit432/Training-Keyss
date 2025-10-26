import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Menu'),
          backgroundColor: Colors.blue,
          actions: [
            TextButton(
              onPressed: () {
                print('Home tapped');
              },
              child: Text('Home', style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                print('About tapped');
              },
              child: Text('About', style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                print('More tapped');
              },
              child: Text('More', style: TextStyle(color: Colors.white)),
            ),
            IconButton(
              icon: Icon(Icons.notifications),
              color: Colors.white,
              onPressed: () {
                print('Notification icon tapped');
              },
            ),
          ],
        ),
        body: Center(child: Text('Welcome!')),
      ),
    );
  }
}
