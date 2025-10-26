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
      title: 'CircleAvator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'CircleAvator'),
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

        //1.give  height and height help of container
        // child: Container(
        //   height: 200,
        //   height: 200,
        //   child: CircleAvatar(
        //     backgroundImage:(NetworkImage('https://cdn.pixabay.com/photo/2018/03/02/09/04/lotus-3192656_1280.png')),
        //     backgroundColor: Colors.yellowAccent,
        //   ),
        // ),


        // 2.give  height and height help of Rdius
    // child: CircleAvatar(
    //     backgroundImage:(NetworkImage('https://cdn.pixabay.com/photo/2018/03/02/09/04/lotus-3192656_1280.png')),
    //     backgroundColor: Colors.yellowAccent,
    //     // radius:100,
    //   // minRadius: 20,
    //   maxRadius: 50,
    //   ),

        // 3.Name Show in Cicle with backgroundColor
      // child: CircleAvatar(
      //       backgroundColor: Colors.yellowAccent,
      //       child: Text("Name",style: TextStyle(fontSize: 20,color: Colors.red),),
      //       maxRadius: 50,
      //     ),
        
        
        // 4.Photo then Name Show in Cicle with backgroundColor
        child: CircleAvatar(
          maxRadius: 80,
          backgroundColor: Colors.yellowAccent,
          child:Container(
            // color: Colors.blueAccent,
            width: 100,
            height: 120,
            child: Column(
              children: [
                Image.network('https://cdn.pixabay.com/photo/2018/03/02/09/04/lotus-3192656_1280.png'),
                Text("Lotus",style: TextStyle(fontSize: 10,color: Colors.red),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
