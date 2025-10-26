import 'package:flutter/material.dart';
import '../services/api_service.dart';

class GadgetPage extends StatefulWidget {
  @override
  _GadgetPageState createState() => _GadgetPageState();
}

class _GadgetPageState extends State<GadgetPage> {
  List<dynamic> gadgets = [];
  final nameController = TextEditingController();
  final typeController = TextEditingController();
  int? editingGadgetId;

  @override
  void initState() {
    super.initState();
    loadGadgets();
  }

  // Load gadgets from the API =============================================================
  void loadGadgets() async {
    final data = await ApiService().getUserGadgets();
    setState(() => gadgets = data);
  }

  // Add or Update gadget =============================================================
  void submitGadget() async {
    String name = nameController.text;
    String type = typeController.text;

    if (name.isEmpty || type.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('All fields required')));
      return;
    }

    bool success = false;
    if (editingGadgetId == null) {
      success = await ApiService().addGadget(name, type);
    } else {
      success = await ApiService().updateGadget(editingGadgetId!, name, type);
    }

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(editingGadgetId == null ? 'Gadget added' : 'Gadget updated')));
      nameController.clear();
      typeController.clear();
      editingGadgetId = null;
      loadGadgets();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to submit gadget')));
    }
  }

  // Edit a gadget (for update) =============================================================
  void editGadget(Map<String, dynamic> gadget) {
    setState(() {
      nameController.text = gadget['gadget_name'];
      typeController.text = gadget['gadget_type'];
      editingGadgetId = gadget['id'];
    });
  }

  // Delete a gadget =============================================================
  void deleteGadget(int id) async {
    bool success = await ApiService().deleteGadget(id);
    if (success) loadGadgets();
  }

  // Delete all gadgets =============================================================
  void deleteAllGadgets() async {
    bool success = await ApiService().deleteAllGadgets();
    if (success) loadGadgets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Gadgets'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_forever),
            onPressed: deleteAllGadgets,
          )
        ],
      ),










      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Gadget Name'),
            ),
            TextField(
              controller: typeController,
              decoration: InputDecoration(labelText: 'Gadget Type'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: submitGadget,
              child: Text(editingGadgetId == null ? 'Add Gadget' : 'Update Gadget'),
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: gadgets.length,
                itemBuilder: (context, index) {
                  final gadget = gadgets[index];
                  return ListTile(
                    title: Text('${gadget['gadget_name']} (${gadget['gadget_type']})'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => editGadget(gadget),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteGadget(gadget['id']),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
