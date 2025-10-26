import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/counter_provider.dart';
import '../provider/user_provider.dart';
import '../provider/cart_provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context);
    final user = Provider.of<UserProvider>(context);
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("MultiProvider Example")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // =================== UserProvider.login provider =========================
            Text("User: ${user.name}"),
            ElevatedButton(
              onPressed: () => user.login("Mithu"),
              child: Text("Login as Mithu"),
            ),
            SizedBox(height: 20),

            // ======================== CounterProvider.increment =================================
            Text("Counter: ${counter.count}"),
            ElevatedButton(
              onPressed: counter.increment,
              child: Text("Increment Counter"),
            ),
            SizedBox(height: 20),



            // =================  cart Provider.addItem ===================
            Text("Cart: ${cart.items.join(', ')}"),
            ElevatedButton(
              onPressed: () => cart.addItem("Item ${cart.items.length + 1}"),
              child: Text("Add Item to Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
