import 'package:flutter/material.dart';
import './ui_helper/util.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Style Theme',
      theme: ThemeData(
        textTheme: TextTheme(
          headlineLarge: TextStyle(fontSize: 22,fontWeight: FontWeight.w500),
          bodySmall: TextStyle(fontSize: 12,fontWeight: FontWeight.w200),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Style Theme'),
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
        backgroundColor: Colors.orange,
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:Center(
        child: Column(
          children: [
            Text("Hello Word" , style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Colors.lightGreenAccent),),
            Text("Hello Word",style: Theme.of(context).textTheme.bodySmall,),
            Text("Hello Word",style: Theme.of(context).textTheme.headlineLarge!.copyWith(color : Colors.red),),
            Text("Hello Word",style: Theme.of(context).textTheme.bodySmall,),
            Text("Text 5",style: mTextStyle21(),)
          ],
        ),
      ),
    );
  }
}


// create ui_help folder inside util.dart file in lib folder .
import 'package:flutter/material.dart';
TextStyle mTextStyle21(){
  return TextStyle(
    fontSize: 21
  );
}  