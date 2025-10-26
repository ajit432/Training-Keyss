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

  RangeValues values = RangeValues(0  , 100);
  @override
  Widget build(BuildContext context) {

    RangeLabels labesa = RangeLabels(values.start.toString(), values.end.toString());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [


                // LinearGradient
                Container(height: 400,width: 400,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors:[Colors.red, Colors.yellow],
                        begin: FractionalOffset(1.0, 0.0),
                        end: FractionalOffset(0.0, 0.0),

                        // stops: [0.1,0.1]
                    )
                  ),
                ),






                SizedBox(height: 20,),


            // RadialGradient
            Container(height: 400,width: 400,
              decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors:[Colors.green, Colors.yellow],
                    center: Alignment.center,
                      radius: 2,
                      stops: [0.1,0.2]
                  )
              ),
            ),
              ],
            ),
          )
      ),
    );
  }
}
