//todo syntax Of Tween Animations 


import 'package:flutter/material.dart';

// Step 1: Main app entry
void main() {
  runApp(MaterialApp(home: TweenAnimationDemo()));
}

// Step 2: Create StatefulWidget for animation
class TweenAnimationDemo extends StatefulWidget {
  @override
  _TweenAnimationDemoState createState() => _TweenAnimationDemoState();
}

// Step 3: State class with TickerProvider
class _TweenAnimationDemoState extends State<TweenAnimationDemo>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;     // Mandatory: Controls animation
  late Animation<double> _animation;        // Mandatory: Stores tweened values

  @override
  void initState() {
    super.initState();

    // Step 4: Initialize controller
    _controller = AnimationController(
      duration: Duration(seconds: 2), // Duration of animation
      vsync: this,                    // Ticker from current state
    );

    // Step 5: Define Tween animation
    _animation = Tween<double>(
      begin: 100.0,   // Starting value
      end: 300.0,     // Ending value
    ).animate(_controller); // Connect tween to controller

    // Step 6: Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // Always dispose the controller
    super.dispose();
  }

  // Step 7: Build animated UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tween Animation Example")),
      body: Center(
        child: AnimatedBuilder(
          animation: _animation, // Listens to animation value
          builder: (context, child) {
            return Container(
              width: _animation.value,  // Animate width
              height: _animation.value, // Animate height
              color: Colors.blue,       // Static color
            );
          },
        ),
      ),
    );
  }
}




//todo syntax Of Tween Animations 