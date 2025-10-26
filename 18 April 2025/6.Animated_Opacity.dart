import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animations  ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Animations Home Page'),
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
  var _width = 200.0;
  var _height = 100.0;
  bool flag = true;

  bool oppa = true;
  var _opacity = 1.0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(seconds: 1), // Mandatory
              curve: Curves.easeInOut,       // Optional - animation curve
              width: _width,
              height: _height,
              color: Colors.blue,
            ),

            SizedBox(height: 20,),

            ElevatedButton(onPressed: (){
             setState(() {
              if (flag){
                _width = 100.0;
                _height=200.0;
                flag = false;
              }else{
                _width = 200.0;
                _height=100.0;
                flag = true;
              }
             });
            }, child: Text("Animations")),

            SizedBox(height: 20,),

            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(seconds: 2),
              child: Container(
                height: 200,
                width: 400,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              setState(() {
                if (oppa){
                  _opacity = 0.0;
                  oppa = false;
                }else{
                  _opacity = 1.0;
                  oppa = true;
                }
              });
            }, child: Text("Animations Opacity")),

          ],
        )
        ,
      )
    );
  }
}
