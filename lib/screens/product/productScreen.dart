import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercebatch/provider/product_provider.dart';
import 'package:ecommercebatch/screens/users/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../core/colors.dart';
import '../cart/cart_screen.dart';

class Productscreen extends StatefulWidget {
  const Productscreen({super.key});

  @override
  State<Productscreen> createState() => _ProductscreenState();
}

class _ProductscreenState extends State<Productscreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProductProvider>(context, listen: false).fetchProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileScreen()),
              );
            },
            icon: Icon(Icons.person_outline),
          ),

          StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("cart")
                .doc(FirebaseAuth.instance.currentUser!.uid)
                .collection("items")
                .snapshots(),
            builder: (context, snapshot) {
              num totalQuantity = 0;
              if (snapshot.hasData) {
                for (var doc in snapshot.data!.docs) {
                  totalQuantity += (doc["quantity"] ?? 1);
                }
              }
              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_)=> CartScreen()));
                    },
                    icon: Icon(Icons.shopping_cart_outlined),
                  ),
                  if (totalQuantity > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Text(
                        "$totalQuantity",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: appBaseColor,
        title: Text(
          "Product Screen",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
      body: Consumer<ProductProvider>(
        builder: (context, controller, widget) {
          return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,),
            shrinkWrap: true,
            primary: false,
            itemCount: controller.product.length,
            itemBuilder: (context, index) {
              var data = controller.product[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network(
                          "${data.imageUrl}",
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 0.5),
                        Text(
                          "${data.name}",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                          maxLines: 1,
                        ),
                        SizedBox(height: 0.5),
                        Text(
                          "${data.price} Take",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        SizedBox(height: 0.5),
                        Text(
                          "${data.desc}",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        SizedBox(height: 1),

                        ElevatedButton(
                          style: ButtonStyle(
                            minimumSize: WidgetStateProperty.all(Size(375, 45)),
                            backgroundColor: WidgetStateProperty.all<Color>(
                              appBaseColor,
                            ),
                          ),
                          onPressed: () async {
                            final user = FirebaseAuth.instance.currentUser;

                            final cartReference = FirebaseFirestore.instance
                                .collection("cart")
                                .doc(user!.uid)
                                .collection("items")
                                .doc(data.id);

                            final cartSnapshot = await cartReference.get();

                            if (cartSnapshot.exists) {
                              cartReference.update({
                                "quantity": FieldValue.increment(1),
                              });
                            } else {
                              cartReference.set({
                                "id": data.id,
                                "name": data.name,
                                "price": data.price,
                                "imageUrl": data.imageUrl,
                                "quantity": 1,
                              });

                              Fluttertoast.showToast(
                                msg: "${data.name} Cart Successfully",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            }
                          },
                          child: Text(
                            "Add to Cart",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),

                        SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}