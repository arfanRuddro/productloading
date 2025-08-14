import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercebatch/core/colors.dart';
import 'package:ecommercebatch/provider/product_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../widgets/category_chip.dart';
import '../widgets/promo_banner.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {'name': 'Apparel', 'icon': Icons.checkroom},
    {'name': 'School', 'icon': Icons.school},
    {'name': 'Sports', 'icon': Icons.sports_basketball},
    {'name': 'Electronic', 'icon': Icons.devices},
    {'name': 'All', 'icon': Icons.grid_view},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery address',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.normal,
              ),
            ),
            Row(
              children: [
                Text(
                  'Mirpur Dhaka',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(Icons.keyboard_arrow_down, color: Colors.black),
              ],
            ),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
                onPressed: () {
                  // Navigate to cart screen
                },
              ),

            ],
          ),
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  onChanged: (value) {
                    context.read<ProductProvider>().setSearchQuery(value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search here ...',
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
            ),

            // Promo Banners
            Container(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  PromoBanner(
                    title: 'UPTO\n60% OFF',
                    subtitle: 'School Collections',
                    color: Colors.orange[100]!,
                    accentColor: Colors.orange,
                  ),
                  SizedBox(width: 12),
                  PromoBanner(
                    title: 'ELECTRONICS\nGET DRONE\n40%',
                    subtitle: '',
                    color: Colors.blue[700]!,
                    accentColor: Colors.blue,
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),

            // Categories
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Category',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 12),
            Container(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Consumer<ProductProvider>(
                    builder: (context, productProvider, child) {
                      return CategoryChip(
                        name: category['name'],
                        icon: category['icon'],
                        isSelected: productProvider.selectedCategory == category['name'],
                        onTap: () {
                          productProvider.setCategory(category['name']);
                        },
                      );
                    },
                  );
                },
              ),
            ),

            SizedBox(height: 24),

            // Recent Products
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent product',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      Text('Filters', style: TextStyle(color: Colors.grey[600])),
                      SizedBox(width: 4),
                      Icon(Icons.tune, color: Colors.grey[600], size: 20),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),

            // Products Grid
            Consumer<ProductProvider>(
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
                                "${data.price} Taka",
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

            SizedBox(height: 100), // Bottom navigation space
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}