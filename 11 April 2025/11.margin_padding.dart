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
         title: Center(child: Text("Margin"))
       ),
       body: Container(
         margin: EdgeInsets.all(15),
         // height: 50,
         // width: 100,
         color: Colors.blueAccent,
         child: Padding(padding: EdgeInsets.all(1),
                        child: Text("Margin" , style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
         ),
       ),
     );
  }

}