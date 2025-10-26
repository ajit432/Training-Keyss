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
       body: Row(
         children: [
           Center(
             child: Container(
               child: Column(
                 children: [
                   Expanded(flex: 1,child: Container(height:100,width: 120,color: Colors.blueAccent,),),
                   Expanded(flex: 2,child: Container( height: 100,width: 120, color: Colors.green,),),
                   Expanded(flex: 4,child: Container(height:100,width: 120,color: Colors.red,),),
                   Expanded(flex: 5,child: Container(height:100, width: 120,color: Colors.black,),),
                 ],
             ),
             ),
           ),
           Expanded(flex: 1,child: Container(height:100, width: 20,color: Colors.blueAccent,),),
           Expanded(flex: 2,child: Container( height: 100, width: 20,color: Colors.green,),),
           Expanded(flex: 4,child: Container(height:100, width: 20,color: Colors.red,),),
           Expanded(flex: 5,child: Container(height:100, width: 20,color: Colors.black,),),
         ],
       )
     );
  }

}