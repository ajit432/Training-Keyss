import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'profile.dart';
import './register.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passController = TextEditingController();

  void login() async {
    bool success = await ApiService().login(emailController.text, passController.text);
    if (success) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfilePage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Login')),
        body: Padding(
            padding: EdgeInsets.all(16),
            child: Column(children: [
              TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email')),
              TextField(controller: passController, obscureText: true, decoration: InputDecoration(labelText: 'Password')),
              SizedBox(height: 20),
              ElevatedButton(onPressed: login, child: Text('Login')),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterPage()));
                },
                child: Text('Don\'t have an account? Register'),
              )
            ])));
  }
}
