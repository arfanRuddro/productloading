
import 'package:ecommercebatch/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: appBaseColor,
        title: Text(
          "Login Screen",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
      body: Consumer<AuthServices>(
        builder: (context, authServices, widget) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(28.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextField(
                    keyboardType: TextInputType.emailAddress,
                    controller: authServices.emailControler,
                    decoration: InputDecoration(
                      hintText: "Enter email address",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Password Field
                  TextField(
                    keyboardType: TextInputType.text,
                    controller: authServices.passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter your password",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 50),

                  authServices.isLoading
                      ? Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                    style: ButtonStyle(
                      minimumSize: WidgetStateProperty.all(Size(400, 55)),
                      backgroundColor: WidgetStateProperty.all<Color>(
                        appBaseColor,
                      ),
                    ),
                    onPressed: () {
                      authServices.login(context);
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}