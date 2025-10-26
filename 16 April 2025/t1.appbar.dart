import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyHomePage(),
  ));
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AppBar Example'),
        backgroundColor: Colors.teal,
        // centerTitle: true,
        elevation: 4,
        leading: Icon(Icons.menu),
        actions: [

          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              print('Search tapped');
            },
          ),

          
          IconButton(
            icon: Icon(Icons.more_vert),
            onPressed: () {
              print('More tapped');
            },
          ),
        ],
      ),
      body: Center(
        child: Text('Hello Flutter!'),
      ),
    );
  }
}

