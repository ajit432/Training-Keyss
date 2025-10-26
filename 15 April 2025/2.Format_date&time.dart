import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Date Format Patterns',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Date Format Patterns'),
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
    var current_time = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
      child: Container(
        height: 200,
        width: 200,
        color: Colors.cyan,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('The Current Date&time is : $current_time'),
            Text("Hms  ;${DateFormat("Hms").format(current_time)}"),
            Text("jms ;${DateFormat("jms").format(current_time)}"),
            Text("yMMMd ;${DateFormat("yMMMd").format(current_time)}"),
            Container(height: 10,),
            ElevatedButton(onPressed:(){
              setState((){});
            },child: Text('Current Time '))
          ],
        ),
      ),
        ),
      );
  }
}
 