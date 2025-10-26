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
  myCllback (){
    print("Btn Is Ckicked....");
        
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Call Back Functions'),
      ),
      body: Column(
        children: [

          ElevatedButton(
            child:  Text("Click ElevatedButton"),
            onPressed: (){
              print('Clikected.............');
            },
          ),

          Container(height: 10,),
          //
          ElevatedButton(
              child: Text("I am a Outline"),
            onPressed: myCllback,
          ),
        ],
      )
      );
  }
}
