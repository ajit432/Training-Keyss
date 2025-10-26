import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: MyHomePage()));

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String serverData = 'No data received';

  // Simulate server request
  Future<void> fetchData(BuildContext context) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // Show Snackbar with loading indicator
    final snackBar = SnackBar(
      duration: Duration(minutes: 1), // Long duration to show until dismissed
      content: Row(
        children: [
          CircularProgressIndicator(),
          SizedBox(width: 16),
          Text('Fetching data from server...'),
        ],
      ),
    );

    scaffoldMessenger.showSnackBar(snackBar);

    // Simulate delay as if calling server
    await Future.delayed(Duration(seconds: 3));

    // Dismiss the current snackbar
    scaffoldMessenger.hideCurrentSnackBar();

    // Update UI with fetched data
    setState(() {
      serverData = 'Server data received at ${DateTime.now()}';
    });

    // Show a confirmation snackbar
    scaffoldMessenger.showSnackBar(
      SnackBar(content: Text('Data loaded successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Snackbar with Loading Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(serverData),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => fetchData(context),
              child: Text('Load Data'),
            ),
          ],
        ),
      ),
    );
  }
}
