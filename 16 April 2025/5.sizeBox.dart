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
      title: 'SizedBox Widget',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'SizedBox Widgets'),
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

      body:  Column(
        children: [
          // Example 1: Regular SizedBox (fixed height spacing)
          Container(
            color: Colors.red,
            child: const Text('Above SizedBox (20 height)'),
          ),
          const SizedBox(height: 20), // adds vertical spacing
          Container(
            color: Colors.green,
            child: const Text('Below SizedBox (20 height)'),
          ),

          const SizedBox(height: 30), // spacer between sections

          // Example 2: SizedBox.expand
          Container(
            height: 100,
            width: double.infinity,
            color: Colors.grey.shade200,
            child: SizedBox.expand(
              child: Container(
                color: Colors.blue,
                child: const Center(child: Text('SizedBox.expand')),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Example 3: SizedBox.shrink
          Row(
            children: [
              Container(
                color: Colors.orange,
                padding: const EdgeInsets.all(8),
                child: const Text('Start'),
              ),
              const SizedBox.shrink(), // takes no space
              Container(
                color: Colors.purple,
                padding: const EdgeInsets.all(8),
                child: const Text('End'),
              ),

              const SizedBox(height: 30 , width: 30,),

              SizedBox.square(
                dimension: 200,
                child: Container(color: Colors.red, child: Center(child: Text('SizedBox square')),),
              )
            ],
          ),
        ],
      )
   
    );
  }
}
