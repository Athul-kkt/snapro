import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/auth_service.dart';
import 'package:snapro/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool loading = false;

  void submit() async {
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
      webBgColor: "linear-gradient(to left, #252734, #252734)",
    );

    if (message == "Login Successful") {
      setState(() {
        loading = false;
      });
      Navigator.pop(context);
    } else {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CustomColor.bluePrimary,
        title: const Text(
          "Login With your Cridentials",
          style: TextStyle(
            fontSize: 20,
            height: 1.5,
            fontWeight: FontWeight.bold,
            color: CustomColor.textWhite,
          ),
        ),
      ),
      // backgroundColor: CustomColor.scaffoldbg,
      body: Stack(
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: screenSize.height * 0.4,
              width: screenSize.width * 0.7,
              constraints: const BoxConstraints(minHeight: 450),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ShaderMask(
                  //   shaderCallback: (bounds) {
                  //     return LinearGradient(
                  //             colors: [
                  //           CustomColor.scaffoldbg.withOpacity(0.6),
                  //           CustomColor.scaffoldbg.withOpacity(0.6)
                  //         ],
                  //             begin: Alignment.topCenter,
                  //             end: Alignment.bottomCenter)
                  //         .createShader(bounds);
                  //   },
                  //   blendMode: BlendMode.srcATop,
                  //   child: Image.asset(
                  //     "assets/images/Logo.png",
                  //     width: screenSize.width * 0.4,
                  //   ),
                  // ),
                  const SizedBox(height: 15),
                  CustomTextField(
                    hintText: "Email",
                    controller: _usernameController,
                  ),
                  const SizedBox(height: 15),
                  CustomTextField(
                    hintText: "Password",
                    controller: _passwordController,
                    obscureText: true,
                    submit: submit,
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: 100,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CustomColor.blueButton,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10), // <-- Radius
                        ),
                      ),
                      onPressed: submit,
                      child: const Text(
                        "Login",
                        style: TextStyle(color: CustomColor.textWhite),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
          loading ? const LoadingPage() : const SizedBox(),
        ],
      ),
    );
  }
}
