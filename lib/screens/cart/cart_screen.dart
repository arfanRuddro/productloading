import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercebatch/screens/checkout/checkoutScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/colors.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double calculateTotal(List<QueryDocumentSnapshot> cartItems) {
    double total = 0.0;
    for (var item in cartItems) {
      final price = double.parse(item["price"].toString());
      final quantity = item["quantity"] as int;
      total += price * quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final cartReference = FirebaseFirestore.instance
        .collection("cart")
        .doc(user!.uid)
        .collection("items");

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: appBaseColor,
        title: Text(
          "Cart Screen",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: cartReference.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final cartItems = snapshot.data!.docs;
            if (cartItems.isEmpty) {
              return Center(child: Text("Your Cart is empty"));
            }

            final totalAmount = calculateTotal(cartItems);

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final data = cartItems[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          elevation: 10,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  "${data["imageUrl"]}",
                                  height: 100,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),

                                Text("Title : ${data["name"]}"),
                                Text("Price : ${data["price"]}"),
                                Text(
                                  "Subtotal :  ${int.parse(data["price"]) * data["quantity"]}",
                                ),
                                Text("Quantity : ${data["quantity"]}"),

                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        int quanity = data["quantity"];
                                        if (quanity > 1) {
                                          cartReference.doc(data.id).update({
                                            "quantity": quanity - 1,
                                          });
                                        } else {
                                          cartReference.doc(data.id).delete();
                                        }
                                      },
                                      icon: Icon(Icons.remove, size: 40),
                                    ),

                                    Text(" ${data["quantity"]}"),

                                    IconButton(
                                      onPressed: () {
                                        cartReference.doc(data.id).update({
                                          "quantity": FieldValue.increment(1),
                                        });
                                      },
                                      icon: Icon(Icons.add, size: 40),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 30),

                                SizedBox(height: 30),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Text(
                  "Order Subtotal Amount : ${totalAmount.toStringAsFixed(2)}",
                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ButtonStyle(
                    minimumSize: WidgetStateProperty.all(Size(400, 55)),
                    backgroundColor: WidgetStateProperty.all<Color>(
                      appBaseColor,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) =>  Checkoutscreen(totalAmount: totalAmount.toString(),)),
                    );
                  },
                  child: Text(
                    "Proceed To Checkout",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                SizedBox(height: 40),
              ],
            );
          }
          return Container();
        },
      ),
    );
  }
}