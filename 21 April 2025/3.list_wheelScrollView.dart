import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // Root of the app
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Wheel Scroll View',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FirstPage(),
    );
  }
}

class FirstPage extends StatelessWidget {
  // First screen with a tappable image




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List Wheel Scroll View')),
      body:  ListWheelScrollView(itemExtent: 100,
          children: [
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            Container(width: 300,color: Colors.red,),
            

          ]
      
      
      )
    );
  }
}


