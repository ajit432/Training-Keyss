import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login.dart';
import 'gadgets.dart';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? profile;

  @override
  void initState() {
    super.initState();
    ApiService().getProfile().then((data) {
      setState(() {
        profile = data;
      });
    });
  }

  void logout() async {
    await ApiService().logout();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    if (profile == null) return Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
        appBar: AppBar(
          title: Text('Profile'),
          actions: [
            IconButton(onPressed: logout, icon: Icon(Icons.logout)),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Full Name: ${profile!['full_name']}'),
            Text('Email: ${profile!['email']}'),
            SizedBox(height: 20),
            ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => GadgetPage()));
                },
                child: Text('Manage Gadgets'))
          ]),
        ));
  }
}
