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
      title: 'Wrap with Widget',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Wrap Widgets'),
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

      body: Column(
        children: [
          // Wrap Widgets
          // Wrap(
          //   direction: Axis.horizontal, // or Axis.vertical
          //   spacing: 8.0,
          //   runSpacing: 4.0,
          //   alignment: WrapAlignment.start,
          //   children: [
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.red,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.yellow,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.green,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.red,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.cyan,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.green,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.red,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.yellow,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.green,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.red,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.green,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.red,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.yellow,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.green,),
          //     ),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(height: 200,width: 200,color: Colors.red,),
          //     ),
          //
          //
          //   ],
          // ),




          // 2nd Child
        //   SingleChildScrollView(
        //   scrollDirection: Axis.horizontal,
        //   child: Row(
        //     children: [
        //       Container(height: 200,width: 200,color: Colors.red,),
        //       Container(height: 200,width: 200,color: Colors.yellow,),
        //       Container(height: 200,width: 200,color: Colors.green,),
        //       Container(height: 200,width: 200,color: Colors.red,),
        //       Container(height: 200,width: 200,color: Colors.cyan,),
        //       Container(height: 200,width: 200,color: Colors.green,),
        //       Container(height: 200,width: 200,color: Colors.red,),
        //       Container(height: 200,width: 200,color: Colors.yellow,),
        //       Container(height: 200,width: 200,color: Colors.green,),
        //       Container(height: 200,width: 200,color: Colors.red,),
        //       Container(height: 200,width: 200,color: Colors.cyan,),
        //       Container(height: 200,width: 200,color: Colors.green,),
        //     ],
        //   ),
        // ),






// Wrap with some properties
         Wrap(
           // direction: Axis.horizontal, // or Axis.vertical
           direction: Axis.vertical,
           spacing: 8.0,
           runSpacing: 4.0,
           alignment: WrapAlignment.start,
           // runAlignment: ,
           // crossAxisAlignment: ,
           children: [
             Container(height: 200,width: 200,color: Colors.red,),
                   Container(height: 200,width: 200,color: Colors.yellow,),
                   Container(height: 200,width: 200,color: Colors.green,),
                   Container(height: 200,width: 200,color: Colors.red,),
                   Container(height: 200,width: 200,color: Colors.cyan,),
                   Container(height: 200,width: 200,color: Colors.green,),
                   Container(height: 200,width: 200,color: Colors.red,),
                   Container(height: 200,width: 200,color: Colors.yellow,),
                   Container(height: 200,width: 200,color: Colors.green,),
                   Container(height: 200,width: 200,color: Colors.red,),
                   Container(height: 200,width: 200,color: Colors.cyan,),
                   Container(height: 200,width: 200,color: Colors.green,),
           ],
         )
      ]
      )
       // Alt + Enter Android Studio shortcut:Wrap with Widget
    );
  }
}
