import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GridExample(),

    );
  }
}

class GridExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GridView.extent Example'),
      ),
      body:Center(
         child:  Container(
            height: 500,
            width: 500,
            color: Colors.yellow,
            child:  GridView.extent(maxCrossAxisExtent: 190,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                Container(color: Colors.red,),
                Container(color: Colors.pink,),
                Container(color: Colors.orange,),
                Container(color: Colors.lightGreenAccent,),
                Container(color: Colors.tealAccent,),
                Container(color: Colors.indigo,),
                Container(color: Colors.red,),
                Container(color: Colors.pink,),
                Container(color: Colors.orange,),
                Container(color: Colors.lightGreenAccent,),
                Container(color: Colors.tealAccent,),
                Container(color: Colors.indigo,),
                Container(color: Colors.red,),
                Container(color: Colors.pink,),
                Container(color: Colors.orange,),
                Container(color: Colors.lightGreenAccent,),
                Container(color: Colors.tealAccent,),
                Container(color: Colors.indigo,),
              ],
            ),
          )
      )
      );
  }
}
