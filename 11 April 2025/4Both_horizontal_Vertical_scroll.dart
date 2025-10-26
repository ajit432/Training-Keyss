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
      body: SingleChildScrollView( // used for allow to the scroll in Horizonatlly
          child: Column(
            children: [
              //1st Ciloum contains multiple rows
              Container(height: 200, color: Colors.black,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(width: 200,height: 100, color: Colors.grey,),
                    Container(width: 200,height: 100, color: Colors.cyanAccent,),
                    Container(width: 200,height: 100, color: Colors.red,),
                    Container(width: 200, height: 100,color: Colors.deepOrange,),
                    Container(width: 200, height: 100,color: Colors.blueAccent,),
                    Container(width: 200,height: 100, color: Colors.green,),
                    Container(width: 200,height: 100, color: Colors.redAccent,),
                    Container(width: 200, height: 100,color: Colors.yellowAccent,),
                  ],
                ),
              ),
              ),
              //=======================================================
              Container(height: 200, color: Colors.cyanAccent,),
              Container(height: 200, color: Colors.red,),
              Container(height: 200, color: Colors.deepOrange,),
              Container(height: 200, color: Colors.blueAccent,),
              Container(height: 200, color: Colors.green,),
              Container(height: 200, color: Colors.redAccent,),
              Container(height: 200, color: Colors.yellowAccent,),
            ],
          ),
      ),
      );
  }
}
