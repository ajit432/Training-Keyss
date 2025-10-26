import 'package:flutter/material.dart';
import './intropage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chnage Screen One To Another Screen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  IntroPage(),
    );
  }
}

//-------------------------Page 2-------------------------
class MyHomePage extends StatelessWidget{
  var getVale ;
  MyHomePage(this.getVale);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
      ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome To The Home Page '),
              SizedBox(height: 10,),
              Text(' Value Of the 1st Page is : coming $getVale '),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                Navigator.pop(context);
              }, child:  Text("Back")),


            ],
          )),
    );
  }
}




//-------------------------Page 1-------------------------
// class  IntroPage extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Intro Page'),
//       ),
//       body: Column(
//         children: [
//           Text("Welcome To The Intro Page "),
//           SizedBox(height: 10,),
//           ElevatedButton(onPressed: (){
//             Navigator.push(
//                 context ,
//                 MaterialPageRoute(
//                     builder: (context){
//                       return MyHomePage();
//                     }
//                 )
//             );
//           }, child: Text("Change MyHome Page")),
//         ],
//       ),
//     );
//   }
// }


//-------------------page 3------------------

// class  IntroPage2 extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Intro Page 2'),
//       ),
//       body: Column(
//         children: [
//           Text("Welcome To The Intro Page 2 "),
//           SizedBox(
//             height: 10,
//           ),
//           // ElevatedButton(onPressed: (){
//           //   Navigator.push(
//           //       context ,
//           //       MaterialPageRoute(
//           //           builder: (context){
//           //             return MyHomePage();
//           //           }
//           //       )
//           //   );
//           // }, child: Text("Change")),
//         ],
//       ),
//     );
//   }
// }