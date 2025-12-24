import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService {
  Future<String> signin({
    required String email,
    required String password,
  }) async {

    String message = '';
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      await Future.delayed(const Duration(seconds: 1));
      message = 'Login Successful';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-email') {
        message = 'No user found for that email.';
      } else if (e.code == 'invalid-credential') {
        message = 'Wrong password provided for that user.';
      }
    }
    return message;
  }

  Future<void> signout({required BuildContext context}) async {
    await FirebaseAuth.instance.signOut();
    await Future.delayed(const Duration(seconds: 1));
  }

  Future<void> signUpUser(
      String email, String password, BuildContext context) async {
    final FirebaseAuth _auth = FirebaseAuth.instance;
    try {
      // Create user with email and password
    
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Optional: Navigate to another screen or show a success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup successful!")),
      );
    } catch (e) {
      print("Signup failed: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup failed: $e")),
      );
    }
  }

  Future<void> addEventID(
      User? user, String? eventId, BuildContext context) async {
    try {
      await user?.updateDisplayName(eventId);
      await user?.reload(); // Reload to get the updated user data
      print("User created with Event ID name: ${user?.displayName}");

      // Optional: Navigate to another screen or show a success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Event ID added to user successful!")),
      );
    } catch (e) {
      print("failed to add event ID: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to add event ID: $e")),
      );
    }
  }
}
