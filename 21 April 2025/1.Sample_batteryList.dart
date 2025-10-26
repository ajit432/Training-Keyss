import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Entry point of the app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Battery List App',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const BatteryListScreen(),
    );
  }
}

// Battery List Screen
class BatteryListScreen extends StatelessWidget {
  const BatteryListScreen({super.key});

  // Sample list of batteries
  final List<Map<String, String>> batteryList = const [
    {'name': 'Battery A', 'capacity': '3000mAh'},
    {'name': 'Battery B', 'capacity': '4500mAh'},
    {'name': 'Battery C', 'capacity': '5000mAh'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery List'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: batteryList.length,
        itemBuilder: (context, index) {
          final battery = batteryList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.battery_charging_full, color: Colors.green),
              title: Text(battery['name'] ?? 'Unknown'),
              subtitle: Text('Capacity: ${battery['capacity']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Handle tap to view battery details (optional)
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action for adding a new battery
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add Battery button pressed')),
          );
        },
        tooltip: 'Add Battery',
        child: const Icon(Icons.add),
      ),
    );
  }
}
