import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
      //===============================================================
      body:ListView(
        // scrollDirection: Axis.horizontal,
        reverse: true,
        children: [
          Text("One " , style: TextStyle(fontSize: 20,),),
          Text("2 " , style: TextStyle(fontSize: 20,),),
          Text("3 " , style: TextStyle(fontSize: 20,),),
          Text("4 " , style: TextStyle(fontSize: 20,),),
          Text("4 " , style: TextStyle(fontSize: 20,),),
        ],
      ),

      //=====================================================================
    );
  }
}
