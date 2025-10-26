import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GridExample(),

    );
  }
}

class GridExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Call Back Functions'),
      ),
      body:Column(
        children: [
          // part 1
          part1(),
          // part2
          part2(),
          // Expanded(
          //     flex: 3,
          //     child: Container(height: 200, color: Colors.yellow,
          //         child:ListView(
          //           // scrollDirection: Axis.horizontal,
          //           children:[
          //             Container(height: 50, color: Colors.red , child: Text("data"),),
          //             Container(height: 50.0, color: Colors.blue, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.green, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.red, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.blue, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.green, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.red, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.blue, child: Text("data"),),
          //             Container(height: 50.0, color: Colors.green, child: Text("data"),),
          //           ],
          //         ),
          //     )
          // ),
        // // part3
          part3(),
        //   Expanded(
        //     flex: 2,
        //       child: Container(height: 200, color: Colors.pink,
        //         child:ListView(
        //           scrollDirection: Axis.horizontal,
        //           children:[
        //             CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB1',style: TextStyle(color: Colors.white),),),
        //
        //             CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB2',style: TextStyle(color: Colors.black),),),
        //
        //             CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB3',style: TextStyle(color: Colors.yellow),),),
        //
        //             CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB4',style: TextStyle(color: Colors.greenAccent),),),
        //
        //             CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB4',style: TextStyle(color: Colors.amber),),),
        //           ],
        //         ),
        //       ),
        //   ),

          // // part4
          part4(),
          // Expanded(
          //     flex: 1,
          //     child: Container(height: 200, color: Colors.greenAccent,)
          // ),


        ],
      )
      );
  }
}


class part1 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return
    Expanded(
        flex: 4,
        child: Container(height: 200, color: Colors.red,

            child:ListView(
              scrollDirection: Axis.horizontal,
              children:[
                Container(width: 160.0, color: Colors.red , child: Text("data"),),
                Container(width: 160.0, color: Colors.blue, child: Text("data"),),
                Container(width: 160.0, color: Colors.green, child: Text("data"),),
                Container(width: 160.0, color: Colors.red, child: Text("data"),),
                Container(width: 160.0, color: Colors.blue, child: Text("data"),),
                Container(width: 160.0, color: Colors.green, child: Text("data"),),
                Container(width: 160.0, color: Colors.red, child: Text("data"),),
                Container(width: 160.0, color: Colors.blue, child: Text("data"),),
                Container(width: 160.0, color: Colors.green, child: Text("data"),),
              ],
            )

        )
    );
  }
}


class part2 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Expanded(
        flex: 3,
        child: Container(height: 200, color: Colors.yellow,
          child:ListView(
            // scrollDirection: Axis.horizontal,
            children:[
              Container(height: 50, color: Colors.red , child: Text("data"),),
              Container(height: 50.0, color: Colors.blue, child: Text("data"),),
              Container(height: 50.0, color: Colors.green, child: Text("data"),),
              Container(height: 50.0, color: Colors.red, child: Text("data"),),
              Container(height: 50.0, color: Colors.blue, child: Text("data"),),
              Container(height: 50.0, color: Colors.green, child: Text("data"),),
              Container(height: 50.0, color: Colors.red, child: Text("data"),),
              Container(height: 50.0, color: Colors.blue, child: Text("data"),),
              Container(height: 50.0, color: Colors.green, child: Text("data"),),
            ],
          ),
        )
    );

  }
}

class part3 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Container(height: 200, color: Colors.pink,
        child:ListView(
          scrollDirection: Axis.horizontal,
          children:[
            CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB1',style: TextStyle(color: Colors.white),),),

            CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB2',style: TextStyle(color: Colors.black),),),

            CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB3',style: TextStyle(color: Colors.yellow),),),

            CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB4',style: TextStyle(color: Colors.greenAccent),),),

            CircleAvatar(   radius: 40,backgroundColor: Colors.blue,child: Text('AB4',style: TextStyle(color: Colors.amber),),),
          ],
        ),
      ),
    );

  }
}
class part4 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Expanded(
        flex: 1,
        child: Container(height: 200, color: Colors.greenAccent,)
    );

  }
}
