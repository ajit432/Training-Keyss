import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sample Code ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Home Page'),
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
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Container(
        height: 800,
        width: 1300,
        color: Colors.black,
        child : Column(
            children: [
              Container(
                width: 500,
                height: 50,
                color: Colors.black,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Home" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold),),
                    Text("About", style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold),),
                    Text("Services", style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold),),
                    Text("More", style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
//               body of page
              Container(
                height: 420,
                width: 900,
                color: Colors.black,
                child :Row(
                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(width:400, height: 300,color: Colors.black,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Container(width:400, height: 90,color: Colors.red,),
                      // Container(width:400, height: 70,color: Colors.yellow,),
                      // Container(width:400, height: 50,color: Colors.deepPurpleAccent,),
                      // Container(width:400, height: 40,color: Colors.deepOrange,),
    Text(
    "🚀 Build beautiful apps with ease.\n"
    "🎨 Create stunning UIs.\n"
    "💡 Learn, build, and explore Flutter.\n"
    "📱 This area is great for info or text.",
    style: TextStyle(
    color: Colors.white70,
    fontSize: 20,),)
                    ],
                  ),
                  ),

                  // image insert to this conatiner
                  Container(width:400,height: 290,color: Colors.black45,
                  child: Image.asset("assets/img/image1.jpg"),
                  ),
                ],
                ),
              ),

//              footer page
              Container(
                width: 400,
                height: 50,
                color: Colors.black,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(child: Text("BTN"), onPressed: (){print("Clicked Button");},),
                    Text("Footer", style: TextStyle(color: Colors.cyanAccent , fontWeight: FontWeight.bold),),
                    Text("Contact", style: TextStyle(color: Colors.cyanAccent , fontWeight: FontWeight.bold),),
                    Text("Exprience", style: TextStyle(color: Colors.cyanAccent , fontWeight: FontWeight.bold),),

                  ],
              ),
              
            ),
            ],
        ),

      ),
    );
  }
}

