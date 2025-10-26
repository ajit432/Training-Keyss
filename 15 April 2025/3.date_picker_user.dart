import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Date & Time Pikeer ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Date & Time Pikeer '),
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
    var current_time = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
      child: Container(
        height: 200,
        width: 200,
        color: Colors.cyan,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Select your Date And Time'),

            Container(height: 10,),
            // Date select
            ElevatedButton(onPressed:() async {
              DateTime? datePicked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2026),
              );
              if(datePicked != null){
                print("The Date : ${datePicked.year}-${datePicked.month}-${datePicked.day}");
              }
            },child: Text('Show Date')),

            // select the time
            ElevatedButton(onPressed:() async  {
              TimeOfDay? timePicked =  await  showTimePicker(
                  context: context,
                  initialTime:TimeOfDay.now(),
                initialEntryMode: TimePickerEntryMode.input,
              );
              if(timePicked != null){
                print("The Time : ${timePicked.hour}- ${timePicked.minute}");
              }
            },child: Text('Show Time'))
          ],
        ),
      ),
        ),
      );
  }
}
