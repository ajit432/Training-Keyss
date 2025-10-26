import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Custom Fonts',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Custom Fonts'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    var arrname = ['Ajit','Rasmi','Deepankar','Abhi','Roji'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
       child: Text('Hi I Am Ajit Welcome To Our Land:' , style: TextStyle(fontFamily: 'MainFont'),),
      ),
    );
  }
}






// create a folder like assets inside the assets create another folder fonts 


// inside the pubspec.yaml 
  // # example:
  // fonts:
  //   - family: MainFont(name by calling)
  //     fonts:
  //        - asset: assets/fonts/Bulgaria Dreams Regular.ttf