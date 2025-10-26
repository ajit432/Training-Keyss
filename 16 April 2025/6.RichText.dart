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
      title: 'RichText Widget',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'RichText Widgets'),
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

      body:Center(
        child: RichText(
          text: TextSpan(
            style: TextStyle(color: Colors.black , fontSize: 20),
            children: <TextSpan>[
              TextSpan(text: 'Hello '),
              TextSpan(text: 'World!', style: TextStyle( fontSize: 30, fontWeight: FontWeight.bold)),
              TextSpan(text: ' and '),
              TextSpan(text: 'Welcome ', style: TextStyle(color: Colors.red)),
              TextSpan(text: 'To '),
              TextSpan(text: 'Flutter',style: TextStyle( color: Colors.green, fontSize: 30, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      )

   
    );
  }
}
