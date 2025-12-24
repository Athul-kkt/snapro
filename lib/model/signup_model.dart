import 'package:flutter/material.dart';

class SignupModel {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController eventIdController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController instagramIdController = TextEditingController();
  final TextEditingController youtubeLinkController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    eventIdController.dispose();
    confirmPasswordController.dispose();
    locationController.dispose();
    instagramIdController.dispose();
    youtubeLinkController.dispose();
    contactController.dispose();
  }

  Map<String, String> get clientValues => {
        'name': nameController.text,
        'email': emailController.text,
        'password': passwordController.text,
        'eventId': eventIdController.text,
        'contact': contactController.text,
      };

  Map<String, String> get photographerValues => {
        'name': nameController.text,
        'email': emailController.text,
        'password': passwordController.text,
        'location': locationController.text,
        'instagramId': instagramIdController.text,
        'youtubeLink': youtubeLinkController.text,
        'contact': contactController.text,
      };
  Map<String, String> get assistantValues => {
        'name': nameController.text,
        'email': emailController.text,
        'password': passwordController.text,
        'location': locationController.text,
        'instagramId': instagramIdController.text,
        'contact': contactController.text,
      };
}
