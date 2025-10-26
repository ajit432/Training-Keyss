import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // root widget
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TweenExample(),
    );
  }
}

class TweenExample extends StatefulWidget {
  @override
  _TweenExampleState createState() => _TweenExampleState();
}

class _TweenExampleState extends State<TweenExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;  // Controls the animation
  late Animation<double> _animation;     // Stores the tween values

  @override
  void initState() {
    super.initState();

    // 1. Create AnimationController
    _controller = AnimationController(
      duration: Duration(seconds: 2), // total animation time
      vsync: this, // this means it uses the current state as ticker
    );

    // 2. Create Tween and attach it to the controller
    _animation = Tween<double>(begin: 100, end: 300).animate(_controller);

    // 3. Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // Always dispose the controller!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tween Animation")),
      body: Center(
        child: AnimatedBuilder(
          animation: _animation, // watches the animation value
          builder: (context, child) {
            return Container(
              width: _animation.value,   // changing width
              height: _animation.value,  // changing height
              color: Colors.blue,
            );
          },
        ),
      ),
    );
  }
}
