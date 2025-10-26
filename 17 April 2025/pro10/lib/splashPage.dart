import 'dart:async';
import './intro.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget{
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), (){
      Navigator.pushReplacement(context ,
          MaterialPageRoute(
              builder: (context){
                return IntroPage();
              }
          )
      );
    });
  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Container(
       height: double.infinity,
      width: double.infinity,
      color: Colors.blueGrey,
       child: Center(
         child: Text("Please Wait Some Times ",
         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
         ),
       ),
     ),
   );
  }
}