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
    var arrcol =[
      Colors.red,
      Colors.blueGrey,
      Colors.yellow,
      Colors.green,
      Colors.greenAccent,
      Colors.orange,
      Colors.pink,
      Colors.red,
      Colors.blueGrey,
      Colors.yellow,
      Colors.green,
      Colors.greenAccent,
      Colors.orange,
      Colors.pink,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('GridView.builder Example'),
      ),
      body: GridView.builder(itemBuilder: (context , index){
        return Container(color: arrcol[index],);
      },
          itemCount: arrcol.length,  
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, crossAxisSpacing: 10, mainAxisSpacing: 10)
        // gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 100, crossAxisSpacing: 10, mainAxisSpacing: 10),
      )
      );
  }
}
