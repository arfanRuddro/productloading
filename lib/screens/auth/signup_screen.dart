
import 'package:ecommercebatch/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/colors.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appBaseColor,
        elevation: 3,
        centerTitle: true,
        title: Text("Register Screen",style: TextStyle(fontSize: 18,color: Colors.white),),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(28.0),
          child: Consumer<AuthServices>(
            builder: (context, authProvider, child) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),

                  // Name Field
                  TextField(
                    keyboardType: TextInputType.name,
                    controller: authProvider.nameControler,
                    decoration: InputDecoration(
                      hintText: "Enter your username",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Email Field
                  TextField(
                    keyboardType: TextInputType.emailAddress,
                    controller: authProvider.emailControler,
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
                    controller: authProvider.passwordController,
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
                  SizedBox(height: 20),

                  // Address Field
                  TextField(
                    keyboardType: TextInputType.streetAddress,
                    controller: authProvider.addressController,
                    decoration: InputDecoration(
                      hintText: "Enter your address",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: appBaseColor, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Gender Dropdown - Fixed
                  Container(
                    height: 55,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        hint: Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text("Select Your Gender"),
                        ),
                        value: authProvider.selectedGender.isEmpty
                            ? null
                            : authProvider.selectedGender,
                        isExpanded: true,
                        items: authProvider.genderArray.map((genderData) {
                          return DropdownMenuItem(
                            value: genderData,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(genderData),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            authProvider.selectedGender = value;
                          }
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: 40),

                  // Submit Button
                  ElevatedButton(
                    style: ButtonStyle(
                      minimumSize: WidgetStateProperty.all(Size(400, 55)),
                      backgroundColor: WidgetStateProperty.all<Color>(appBaseColor),
                    ),
                    onPressed: authProvider.isLoading
                        ? null
                        : () {
                      authProvider.signUp(context);
                    },
                    child: authProvider.isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                      "Submit",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),


                  SizedBox(height: 40),


                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=> LoginScreen()));
                    },
                    child: Text("Already have an account? Log in",style: TextStyle(
                        fontSize: 20,color: Colors.black,
                        decoration: TextDecoration.underline
                    ),),
                  ),


                ],
              );
            },
          ),
        ),
      ),
    );
  }
}