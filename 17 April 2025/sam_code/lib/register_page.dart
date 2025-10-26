
import './login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget{
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final TextEditingController username_Controller = TextEditingController();
  final TextEditingController email_Controller = TextEditingController();
  final TextEditingController password_Controller = TextEditingController();
    bool _obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
     return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Center(
        child: Container(
          width: 500,
          height: 800,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                  //------------ User name Field --------------------------
                  TextFormField(
                    controller: username_Controller,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

              // -------------Email Field -------------------------------------
                  TextFormField(
                    controller: email_Controller,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,

                  ),
                  const SizedBox(height: 16),

                  // -----------------Password Field---------------------------
                  TextFormField(
                    controller: password_Controller,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),

                  ),
                  const SizedBox(height: 24),

                  //-------------- Register Button -------------------------------
                  ElevatedButton(
                    onPressed: () {
                        String username = username_Controller.text;
                        String email = email_Controller.text;
                        String password = password_Controller.text;

                        // For now, just print the values
                        print('Register Page Data');
                        print('Username: $username');
                        print('Email: $email');
                        print('Password: $password');
                        print('--------------');
                      },
                    child: const Text('Register'),
                  ),
                const SizedBox(height: 14),
              //-------------- Login Button -------------------------------
              ElevatedButton(onPressed: (){
                Navigator.push(
                    context ,
                    MaterialPageRoute(
                        builder: (context){
                          return LoginPage();
                        }
                    )
                );
              }, child: Text("Go to Login")),
                ],
          ),
        ),
      ),
     );
  }
}