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
  @override
  Widget build(BuildContext context) {
    var arrName =["ajit", "Rasmi","Deep","Abhi","Ram"];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      //===============================================================
      body:ListView.separated(itemBuilder: (context , index){
        return Text(arrName[index],style: TextStyle(fontSize: 20,color: Colors.green),);
      },
        separatorBuilder: (context , index){
        return Divider(height: 50, thickness: 5,);
        },
        itemCount: arrName.length,
        // scrollDirection: Axis.horizontal,
        // reverse: true,
      ),


      //=====================================================================
    );
  }
}
