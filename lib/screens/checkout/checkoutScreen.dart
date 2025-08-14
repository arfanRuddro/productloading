import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercebatch/screens/product/productScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../core/colors.dart';

class Checkoutscreen extends StatefulWidget {
  final String totalAmount;
  const Checkoutscreen({super.key, required this.totalAmount});

  @override
  State<Checkoutscreen> createState() => _CheckoutscreenState();
}

class _CheckoutscreenState extends State<Checkoutscreen> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void placeOrder() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cartSnapshot = await FirebaseFirestore.instance
        .collection("cart")
        .doc(user.uid)
        .collection("items")
        .get();

    List<Map<String, dynamic>> items = cartSnapshot.docs.map((value) {
      return {
        "id": value.id,
        "name": value["name"],
        "price": value["price"],
        "quantity": value["quantity"],
      };
    }).toList();

    final order = {
      "userId": user.uid,
      "items": items,
      "dAddress": addressController.text.trim(),
      "dPhone": phoneController.text.trim(),
      "status": "Pending",
      "subtotalAmount" : "${widget.totalAmount.toString()}",
      "time": FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance.collection("orders").add(order);

    for (var doc in cartSnapshot.docs) {
      await doc.reference.delete();
    }

    Fluttertoast.showToast(
      msg: "Order placed Successfully",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
    Navigator.push(context, MaterialPageRoute(builder: (_) => Productscreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: appBaseColor,
        title: Text(
          "Checkout Screen",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(28.0),
              child: TextField(
                controller: addressController,
                decoration: InputDecoration(
                  hintText: "Delivery Address",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(28.0),
              child: TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  hintText: "Delivery Phone Number",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            SizedBox(height: 30),




            ElevatedButton(
              style: ButtonStyle(
                minimumSize: WidgetStateProperty.all(Size(400, 55)),
                backgroundColor: WidgetStateProperty.all<Color>(appBaseColor),
              ),
              onPressed: () {
                placeOrder();
              },
              child: Text(
                "Place Order",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}