import 'package:flutter/material.dart';
import '../services/api_service.dart';
import './gadgets.dart';
import './register.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
    bool success = await ApiService.login(
      emailController.text,
      passwordController.text,
    );

    if (success) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GadgetScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Center(
        child: Container(
          width: 500,
          height: 400,
          // color: Colors.red,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email')),
                TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Password')),
                SizedBox(height: 20),
                ElevatedButton(onPressed: login, child: Text('Login')),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen())),
                  child: Text('No account? Register'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
