// import './main.dart';
// import 'package:flutter/material.dart';
//
// class  IntroPage extends StatefulWidget{
//   @override
//   State<IntroPage> createState() => _IntroPageState();
// }
//
// class _IntroPageState extends State<IntroPage> {
//   var Value = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//
//    return Scaffold(
//      appBar: AppBar(
//       title: Text('Intro Page'),
//      ),
//      body: Center(
//        child: Container(
//          width: 500,
//          child: Column(
//            mainAxisAlignment: MainAxisAlignment.center,
//            children: [
//              Text("Welcome To The Intro Page "),
//
//              SizedBox(height: 10,),
//              TextFormField(
//                controller: Value,
//                decoration: const InputDecoration(
//                  labelText: 'Enter Some Value',
//                  border: OutlineInputBorder(),
//                ),
//                keyboardType: TextInputType.emailAddress,
//
//              ),
//              SizedBox(height: 10,),
//              ElevatedButton(onPressed: (){
//               Navigator.push(
//                 context ,
//                  MaterialPageRoute(
//                   builder: (context){
//                     return MyHomePage(Value.text);
//                      }
//                      )
//                      );
//              }, child: Text("Change")),
//            ],
//          ),
//        ),
//      ),
//    );
//   }
// }