import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Date & Time ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: ' Home Page'),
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
            Text('The Current hour is : ${current_time.hour}'),
            Text('The Current minute is : ${current_time.minute}'),
            Text('The Current year is : ${current_time.year}'),
            Text('The Current month is : ${current_time.month}'),
            Text('The Current day is : ${current_time.day}'),
            Text('The Current weekday is : ${current_time.weekday}'),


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
