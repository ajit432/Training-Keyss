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
      title: 'List With Map',
      theme: ThemeData( 
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'List With Map Home Page',),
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
  var users = [
    { "name": "Alice", 'phone': "9876543210", 'no': "1" },
    { "name": "Bob", 'phone': "8765432109", 'no': "2" },
    { "name": "Charlie", 'phone': "7654321098", 'no': "3" },
    { "name": "David", 'phone': "6543210987", 'no': "4" },
    { 'name': "Eve", 'phone': "5432109876", 'no': "5" },
    { 'name': "Frank", 'phone': "4321098765", 'no': "6" },
    { 'name': "Grace", 'phone': "3210987654", 'no': "7" },
    { 'name': "Hannah", 'phone': "2109876543", 'no': "8" },
    { 'name': "Isaac", 'phone': "1098765432", 'no': "9" },
    { 'name': "Julia", 'phone': "9988776655", 'no': "10" },
    { 'name': "Kevin", 'phone': "8877665544", 'no': "11" },
    { 'name': "Laura", 'phone': "7766554433", 'no': "12" }
  ];


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:  Container(
        child: ListView(
          children: users.map((xyz){
            return ListTile(
              leading: Icon(Icons.account_circle),
              title: Text(xyz['name'].toString()),
              subtitle: Text(xyz['phone'].toString()),
              trailing:CircleAvatar(
                  child: Text(xyz['no'].toString()),
                backgroundColor: Colors.green,
                radius: 10,
              ),
            );
          }
          ).toList(),
        ),
      )
    );
  }
}
