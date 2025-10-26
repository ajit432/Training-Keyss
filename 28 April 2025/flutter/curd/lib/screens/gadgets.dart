import 'package:flutter/material.dart';
import '../models/gadget_model.dart';
import '../services/api_service.dart';
import '../utils/hive_service.dart';
import './login.dart';

class GadgetScreen extends StatefulWidget {
  @override
  _GadgetScreenState createState() => _GadgetScreenState();
}

class _GadgetScreenState extends State<GadgetScreen> {
  List<Gadget> gadgets = [];

  final nameController = TextEditingController();
  final brandController = TextEditingController();
  final descController = TextEditingController();

  void loadGadgets() async {
    try {
      List<Gadget> loadedGadgets = await ApiService.getGadgets();
      setState(() {
        gadgets = loadedGadgets;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to load gadgets')));
    }
  }
// ======================================= addGadget function ==============================
  void addGadget() async {
    bool success = await ApiService.addGadget(
      nameController.text,
      brandController.text,
      descController.text,
    );

    if (success) {
      nameController.clear();
      brandController.clear();
      descController.clear();
      loadGadgets();
    }
  }

  // ======================================= deleteGadget function ==============================
  void deleteGadget(int id) async {
    bool success = await ApiService.deleteGadget(id);
    if (success) {
      loadGadgets();
    }
  }

  // ======================================= logout function ==============================
  void logout() async {
    await HiveService.clearToken();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
  }

  @override
  void initState() {
    super.initState();
    loadGadgets();
  }


  // ================================= ui Gadget ===================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Gadgets'),
        actions: [
          // Text("User NAme "),
          // SizedBox(width: 20,),
          IconButton(icon: Icon(Icons.logout), onPressed: logout),

        ],
      ),
      body: Center(
        child: Container(

          color: Colors.green,
          width: 500,

          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(controller: nameController, decoration: InputDecoration(labelText: 'Name')),
                    TextField(controller: brandController, decoration: InputDecoration(labelText: 'Brand')),
                    TextField(controller: descController, decoration: InputDecoration(labelText: 'Description')),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed: addGadget, child: Text('Add Gadget')),
                  ],
                ),
              ),


              Expanded(
                child: ListView.builder(
                  itemCount: gadgets.length,
                  itemBuilder: (context, index) {
                    final gadget = gadgets[index];
                    print('The gadget details : $gadget');
                    return ListTile(
                      title: Text(gadget.name),
                      // subtitle: Text(gadget.description),
                      subtitle: Text(gadget.brand),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteGadget(gadget.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
