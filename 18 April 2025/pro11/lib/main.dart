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
  //AnimatedContainer Variables ---------------------------------------------
  var _width = 200.0;
  var _height = 100.0;
  bool flag = true;
// AnimatedOpacity  Variables -------------------------------------------------------------------
  bool oppa = true;
  var _opacity = 1.0;

 // AnimatedCrossFade Variables ----------------------------------------------------------
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //AnimatedContainer ----------------------------------------------------------------------------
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
          
              //AnimatedOpacity --------------------------------------------------------------------------------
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
              SizedBox(height: 20,),
          
          
              // AnimatedCrossFade -------------------------------------------------------------------------------------------
              AnimatedCrossFade(
                firstChild: Container(
                  width: 200,
                  height: 200,
                  color: Colors.blue,
                  child: Center(child: Text('First')),
                ),
                secondChild: Container(
                  width: 200,
                  height: 200,
                  color: Colors.red,
                  child: Center(child: Text('Second')),
                ),
                crossFadeState: _showFirst ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                duration: Duration(seconds: 1),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Switch View"),
                onPressed: () {
                  setState(() {
                    _showFirst = !_showFirst; // Toggle between first and second
                  });
                },
              )
          
            ],
          ),
        )
        ,
      )
    );
  }
}
