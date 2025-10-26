import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // Root of the app
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hero Animation Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FirstPage(),
    );
  }
}

class FirstPage extends StatelessWidget {
  // First screen with a tappable image
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('First Page')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            // Navigate to second screen
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SecondPage()),
            );
          },
          child: Hero(
            tag: 'hero-image', // Same tag on both screens
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network( 'https://imgs.search.brave.com/3rbrKDSdltiSNVQlv_pCckG66rd2oRl22bF4hV-uBto/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA5LzQ2LzA3LzI5/LzM2MF9GXzk0NjA3/Mjk0N19zSDB3bzN4/S3FsQlczOFUyZldD/MURlaldGUjBrUm5S/ay5qcGc' ,
                width: 100,
                height: 100,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  // Second screen where image transitions to
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Page')),
      body: Center(
        child: Hero(
          tag: 'hero-image', // Must match FirstPage tag
          child: Image.network(
            'https://imgs.search.brave.com/Ebah3z5jKAkNQAUCbvzO7YPVXxVU_X5JWQMqGhY5rE4/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzLzM0LzRj/LzMxLzM0NGMzMWFm/MjRkZWNjZTBiNWQ0/NDhjYzVkMDBjMWVm/LmpwZw',
            width: 300,
            height: 300,
          ),
        ),
      ),
    );
  }
}
