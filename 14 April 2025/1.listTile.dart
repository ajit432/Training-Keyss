import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ListView ListTile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'ListView.separated: ListTile'),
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
    var arrname = ['Ajit','Rasmi','Deepankar','Abhi','Roji'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.separated(itemBuilder:(context , index){
        return ListTile(
          leading:Text('${index+1}') ,
          title:Text(arrname[index]) ,
          subtitle: Text('HIII'),
          trailing:Icon(Icons.add_a_photo_outlined) ,
        );
      },
        itemCount: arrname.length,
        separatorBuilder: (context, index){
        return Divider(height: 100,thickness: 2,);
        },
      ),
    );
  }
}
