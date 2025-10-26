import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipRRect  ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'ClipRRect Home Page'),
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
      body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(90),
                  // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(90), topRight: Radius.circular(90)),
                  child: Image.network(
                    'https://cdn.pixabay.com/photo/2025/03/19/16/52/hands-9481149_1280.jpg',
                    width: 400,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
            SizedBox(height: 20,),
                ClipRRect(
                  // borderRadius: BorderRadius.circular(90),
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(90), topRight: Radius.circular(90)),
                  child:  Container(
                    width: 400,
                    height: 400,
                    color: Colors.green,
                  )
                ),
            
            
            
            
            
              ],
            ),
          ),
      ),
    );
  }
}
