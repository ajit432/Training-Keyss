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
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      //! Row Widget 
      body:Container(
//         width: 200,
        height: 200,
        color: Colors.lightGreenAccent,
        child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        Text("A"),
        Text("B"),
        Text("c"),
        Text("d"),
        Text("e"),
        Text("f"),
        Container(
        width: 200,
        height: 200,
        color: Colors.purple,
        //! Column Widget 
          child : Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("1"),
            Text("2"),
            Text("3"),
            Text("4"),
            Text("5"),
            Text("6"),
          ],
          )
        )
      ],
      )
      )
       
         
    );
  }
} 
