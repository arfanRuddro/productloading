import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercebatch/models/users_models.dart';
import 'package:ecommercebatch/screens/auth/login_screen.dart';
import 'package:ecommercebatch/screens/product/productScreen.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthServices extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final TextEditingController nameControler = TextEditingController();
  final TextEditingController emailControler = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController genderController = TextEditingController();

  final genderArray = ["Male", "Female", "Others"];
  String _selectedGender = "";
  bool _isLoading = false;

  // Fixed getter spelling
  String get selectedGender => _selectedGender;
  bool get isLoading => _isLoading;

  // Fixed setter
  set selectedGender(String gender) {
    _selectedGender = gender;
    notifyListeners();
  }

  // Validation method
  String? validateRegistration() {
    if (nameControler.text.trim().isEmpty) {
      return "Name is required";
    }
    if (emailControler.text.trim().isEmpty) {
      return "Email is required";
    }
    if (passwordController.text.trim().isEmpty) {
      return "Password is required";
    }
    if (passwordController.text.trim().length < 6) {
      return "Password must be at least 6 characters";
    }
    if (addressController.text.trim().isEmpty) {
      return "Address is required";
    }
    if (_selectedGender.isEmpty) {
      return "Please select gender";
    }
    return null;
  }

  //Signup Function
  Future<UsersModel?> signUp(BuildContext context) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Validate before proceeding
      String? validationError = validateRegistration();
      if (validationError != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(validationError)));
        _isLoading = false;
        notifyListeners();
        return null;
      }

      final credentials = await _auth.createUserWithEmailAndPassword(
        email: emailControler.text.trim(),
        password: passwordController.text.trim(),
      );

      UsersModel usersModel = UsersModel(
        uid: credentials.user!.uid,
        email: emailControler.text.trim(),
        name: nameControler.text.trim(),
        gender: _selectedGender, // Fixed: using the correct variable
        address: addressController.text.trim(),

      );

      // Save to Firestore
      await _db
          .collection("users")
          .doc(usersModel.uid)
          .set(usersModel.toJson());

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Registration successful!")));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Productscreen()),
      );

      return usersModel;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration failed: ${e.toString()}")),
      );
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //Login Function
  Future login(BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    var credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailControler.text.trim(),
      password: passwordController.text.trim(),
    );

    _isLoading = false;
    notifyListeners();

    log("Response = ${credential.user?.uid}");

    Navigator.push(context, MaterialPageRoute(builder: (_) => Productscreen()));
  }

  //GetCurrentUser /Profile

  Future<UsersModel?> getCurrentUser() async {
    try {
      User? currentuser = _auth.currentUser;

      if (currentuser != null) {
        DocumentSnapshot? doc = await _db
            .collection("users")
            .doc(currentuser.uid)
            .get();

        if (doc.exists) {
          return UsersModel.fromJson(doc.data() as Map<String, dynamic>);
        }
      }
      return null;
    } catch (e) {
      log("error==${e.toString()}");
      return null;
    }
  }

  Future<void> logout(BuildContext context) async {
    _auth.signOut();
    Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
  }

  // Clear controllers
  void clearControllers() {
    nameControler.clear();
    emailControler.clear();
    passwordController.clear();
    addressController.clear();
    dobController.clear();
    _selectedGender = "";
    notifyListeners();
  }
}