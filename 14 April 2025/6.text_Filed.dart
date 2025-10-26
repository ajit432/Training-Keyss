import 'package:flutter/material.dart';
// import './ui_helper/util.dart';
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
      title: 'Text Field',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(title: 'Text Field'),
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
    var emailText = TextEditingController();
    var passwordText = TextEditingController();
    var pno = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.orange,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),



      body:Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              //1st Text Filed
              TextField(
                controller: emailText,
                // enabled: false,  is used to disable to our text field input
                // enabled: false,
                decoration: InputDecoration(
                  hintText: 'Enter Your Email',
                  // focusedBorder decoration the text field
                  focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                  borderSide: BorderSide(
                  color: Colors.yellow,
                    width: 2,
                  ),
                  ),
                  // enabledBorder decoration the text field
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                      borderSide: BorderSide(
                        color: Colors.black,
                        width: 2,
                      ),
                    ),
                  // disabledBorder decoration the text field
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                      borderSide: BorderSide(
                        color: Colors.redAccent,
                        width: 2,
                      ),
                    ),
                    //prefix  Text
                    // prefixText: "Enter Your Email",
                    prefixIcon: Icon(Icons.email,color: Colors.green,),
                    
                    // Sufix  Text
                  // suffixText: 'User Email',
                    // suffixIcon: Icon(Icons.remove_red_eye),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.add_a_photo),
                      onPressed: (){},
                    )

                    // border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(21),
                    // )
                ),
              ),

            // 2nd container for space between the 2 fields
              Container(height: 10,),

              // 2nd Text fields
              TextField(
                controller: passwordText,
                obscureText: true,
                obscuringCharacter: '@',
                decoration: InputDecoration(
                    hintText: 'Enter Your Password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                    )
                ),
              ),
              // 3nd container for space between the 2 fields
              Container(height: 10,),

              // 3rd Text fields
              TextField(
                keyboardType: TextInputType.phone,
                controller: pno,

                decoration: InputDecoration(
                    hintText: 'Enter Your Phone Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    )
                ),
              ),

              // 4th container for space between the 2 fields
              Container(height: 10,),
              // 5th for login button 
              ElevatedButton(onPressed: (){
                String UserEmail = emailText.text;
                String UserPassword = passwordText.text;
                var user_pno = pno.text;
                print('The User Email is : $UserEmail');
                print('The User Password  is : $UserPassword');
                print('The User Phone is : $user_pno');
                print('----------------------------------------------------------------');
              },
                  child: Text('Login' , ))
            ],
          )
        ),
      ),
    );
  }
}
