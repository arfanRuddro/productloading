
import 'package:ecommercebatch/provider/auth_provider.dart';
import 'package:ecommercebatch/provider/product_provider.dart';
import 'package:ecommercebatch/screens/auth/signup_screen.dart';
import 'package:ecommercebatch/screens/product/productScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isChecking = false;
  Widget? startScreen;

  void checkAuthStatus() async {
    User? user = FirebaseAuth.instance.currentUser;
    setState(() {
      if (user != null) {
        startScreen = Productscreen();
      } else {
        startScreen = RegistrationScreen();
      }
      isChecking = false;
    });
  }

  @override
  void initState() {
    super.initState();
    checkAuthStatus();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthServices()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        title: 'Ecommerce App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: startScreen, // or your initial screen
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}