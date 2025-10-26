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
      title: 'Flutter Container',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
       colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Container Page'),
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
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      //! Container Widget 
      // body: Container(
      //   width: 200,
      //   height: 200,
      //   color: Colors.yellowAccent,
      //   child: Text("Hello , welcome ...",),
      // ),
      //! Text Widget 
      // body:Text("Welcome To Our Land.....",style: TextStyle(
      //   fontSize: 20,
      //   color:Colors.yellow,
      //   fontWeight: FontWeight.bold,
      //   backgroundColor: Colors.green,
      // ),
      // ),
        //! Center Widget 
      body:Center(
        child: Container(
        width: 200,
        height: 200,
        color: Colors.yellowAccent,
        child:Center(
           child :Text("Hello , welcome ...", style: TextStyle(color: Colors.cyanAccent),)
        ),
        ),
      ),
    );
  }
} 
