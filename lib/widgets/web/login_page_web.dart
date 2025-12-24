import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/pages/home_page.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/auth_service.dart';
import 'package:snapro/widgets/custom_text_field.dart';

class LoginPageWeb extends StatefulWidget {
  const LoginPageWeb({super.key});

  @override
  State<LoginPageWeb> createState() => _LoginPageWebState();
}

class _LoginPageWebState extends State<LoginPageWeb> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CustomColor.bluePrimary,
        title: const Text(
          "Admin Login",
          style: TextStyle(
            fontSize: 20,
            height: 1.5,
            fontWeight: FontWeight.bold,
            color: CustomColor.hintDark,
          ),
        ),
      ),
      backgroundColor: CustomColor.scaffoldbg,
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        height: screenSize.height * 0.8,
        constraints: const BoxConstraints(minHeight: 350),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Form(
              // key: formKey,
              child: Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 300,
                        child: Column(
                          children: [
                            CustomTextField(
                              hintText: "Email",
                              controller: _usernameController,
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              hintText: "Password",
                              controller: _passwordController,
                              obscureText: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.bluePrimary,
                          ),
                          onPressed: () async {
                            setState(() {
                              loading = true;
                            });
                            String message = await AuthService().signin(
                              email: _usernameController.text,
                              password: _passwordController.text,
                            );
                            Fluttertoast.showToast(
                              msg: message,
                              toastLength: Toast.LENGTH_LONG,
                              gravity: ToastGravity.SNACKBAR,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              webPosition: "center",
                              webBgColor:
                                  "linear-gradient(to left, #252734, #252734)",
                            );

                            if (message == "Login Successful") {
                              setState(() {
                                loading = false;
                              });
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const HomePage(loggedin: true),
                                ),
                              );
                            } else {
                              setState(() {
                                loading = false;
                              });
                            }
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                    ],
                  ),
                  loading
                      ? Container(width: 300, child: const LoadingPage())
                      : const SizedBox(),
                ],
              ),
            ),
            Image.asset("assets/images/Logo.png", width: 300),
          ],
        ),
      ),
    );
  }
}
