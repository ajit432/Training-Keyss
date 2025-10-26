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
         title: Center(child: Text("Home Page"))
       ),
       body: Container(
         width:double.infinity,
         height: double.infinity,
         child: Center(
           child: Container(
             width: 100,
             height: 100,

             decoration: BoxDecoration(
               color: Colors.green,
               borderRadius: BorderRadius.circular(50),//circular we direct pass the value.

               boxShadow: [
                 BoxShadow(
                   blurRadius: 10,
                   color: Colors.tealAccent,
                   spreadRadius: 3,
                 )
               ]
             ),
           ),
         ),
       ),
     );
  }

}