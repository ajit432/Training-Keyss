 import 'package:flutter/material.dart';

void main(){
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       title: "Flutter App",
       theme:  ThemeData(
         primarySwatch: Colors.blue
       ),

       home:firstScreen() ,
     );
  }
}


class firstScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(
           backgroundColor: Theme.of(context).colorScheme.inversePrimary,
         title: Center(child: Text("Padding  "))
       ),
       body: Padding(padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Text('Body1 ' , style: TextStyle(fontSize: 20),),
                          Padding(padding: EdgeInsets.all(10),
                          child: Text('Body2 ' , style: TextStyle(fontSize: 20),),
                          ),
                          Text('Body3 ' , style: TextStyle(fontSize: 20),),
                        ],
                      )
       )
     );
  }

}