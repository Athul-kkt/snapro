import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/signup_model.dart';
import 'package:snapro/model/user_type.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/auth_service.dart';
import 'package:snapro/services/user_service.dart';
import 'package:snapro/utils/user_provider.dart';
import 'package:snapro/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  SignupModel signupModel = SignupModel();
  UserType selectedRole = UserType.client;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CustomColor.bluePrimary,
        title: const Text(
          "Create your Account",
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
              // height: screenSize.height * 0.4,
              width: screenSize.width * 0.7,
              constraints: const BoxConstraints(minHeight: 450),
              child: SingleChildScrollView(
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
                      hintText: "Name",
                      controller: signupModel.nameController,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Email",
                      controller: signupModel.emailController,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Whatsapp Number",
                      controller: signupModel.contactController,
                      inputType: TextInputType.phone,
                    ),
                    const SizedBox(height: 15),

                    Container(
                      decoration: BoxDecoration(
                        color: CustomColor
                            .whiteSecondary, // Same fill as text field
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<UserType>(
                          value: selectedRole,
                          onChanged: (val) =>
                              setState(() => selectedRole = val!),
                          items: UserType.values
                              .where(
                                (role) => role != UserType.admin,
                              ) // 🔍 Remove admin option
                              .map(
                                (role) => DropdownMenuItem(
                                  value: role,
                                  child: Text(
                                    role.displayName,
                                    style: const TextStyle(
                                      color: CustomColor.scaffoldbg,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          icon: const Icon(
                            Icons.arrow_drop_down,
                            color: CustomColor.scaffoldbg,
                          ),
                          dropdownColor: CustomColor.whiteSecondary,
                          isExpanded: true,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),

                    selectedRole == UserType.photographer
                        ? Column(
                            children: [
                              const SizedBox(height: 15),
                              CustomTextField(
                                hintText: "Location",
                                controller: signupModel.locationController,
                              ),
                              const SizedBox(height: 15),
                              CustomTextField(
                                hintText: "Instagram Id",
                                controller: signupModel.instagramIdController,
                              ),
                              const SizedBox(height: 15),
                              CustomTextField(
                                hintText: "Youtube Channel Link",
                                controller: signupModel.youtubeLinkController,
                              ),
                            ],
                          )
                        : const SizedBox(),
                    selectedRole == UserType.assistant
                        ? Column(
                            children: [
                              const SizedBox(height: 15),
                              CustomTextField(
                                hintText: "Location",
                                controller: signupModel.locationController,
                              ),
                              const SizedBox(height: 15),
                              CustomTextField(
                                hintText: "Instagram Id",
                                controller: signupModel.instagramIdController,
                              ),
                            ],
                          )
                        : const SizedBox(),
                    selectedRole == UserType.client
                        ? Column(
                            children: [
                              const SizedBox(height: 15),
                              CustomTextField(
                                hintText: "Event Id",
                                controller: signupModel.eventIdController,
                              ),
                            ],
                          )
                        : SizedBox(),

                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Password",
                      controller: signupModel.passwordController,
                      obscureText: true,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hintText: "Confirm Password",
                      controller: signupModel.confirmPasswordController,
                      obscureText: true,
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CustomColor.blueButton,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              10,
                            ), // <-- Radius
                          ),
                        ),
                        onPressed: () async {
                          // setState(() {
                          //   loading = true;
                          // });
                          // String message = await AuthService().signin(
                          //   email: _usernameController.text,
                          //   password: _passwordController.text,
                          // );
                          // Fluttertoast.showToast(
                          //     msg: message,
                          //     toastLength: Toast.LENGTH_LONG,
                          //     gravity: ToastGravity.SNACKBAR,
                          //     textColor: Colors.white,
                          //     fontSize: 14.0,
                          //     webPosition: "center",
                          //     webBgColor:
                          //         "linear-gradient(to left, #252734, #252734)");

                          // if (message == "Login Successful") {
                          //   setState(() {
                          //     loading = false;
                          //   });
                          //   Navigator.pop(context);
                          // } else {
                          //   setState(() {
                          //     loading = false;
                          //   });
                          // }
                          setState(() {
                            loading = true;
                          });
                          print(signupModel.eventIdController.text);
                          print(signupModel.nameController.text);

                          if (signupModel.passwordController.text ==
                              signupModel.confirmPasswordController.text) {
                            await AuthService()
                                .signUpUser(
                                  signupModel.emailController.text,
                                  signupModel.passwordController.text,
                                  context,
                                )
                                .whenComplete(() async {
                                  if (signupModel
                                      .eventIdController
                                      .text
                                      .isNotEmpty) {
                                    await AuthService()
                                        .addEventID(
                                          FirebaseAuth.instance.currentUser,
                                          signupModel.eventIdController.text,
                                          context,
                                        )
                                        .whenComplete(() async {
                                          await UserService().saveUserData(
                                            FirebaseAuth.instance.currentUser,
                                            context,
                                            data: signupModel.clientValues,
                                            userType: selectedRole.name,
                                          );
                                        })
                                        .whenComplete(() async {
                                          await Provider.of<UserProvider>(
                                            context,
                                            listen: false,
                                          ).manuallyCallAuthStateChanged();
                                        })
                                        .whenComplete(() {
                                          Navigator.of(context).pop();
                                        });
                                  } else {
                                    await UserService().saveUserData(
                                      FirebaseAuth.instance.currentUser,
                                      context,
                                      userType: selectedRole.name,
                                      data:
                                          selectedRole == UserType.photographer
                                          ? signupModel.photographerValues
                                          : selectedRole == UserType.assistant
                                          ? signupModel.assistantValues
                                          : signupModel.clientValues,
                                    );
                                    await Provider.of<UserProvider>(
                                      context,
                                      listen: false,
                                    ).manuallyCallAuthStateChanged();
                                    Navigator.of(context).pop();
                                  }
                                });
                          } else {
                            Fluttertoast.showToast(
                              msg: "Enter required fields",
                              toastLength: Toast.LENGTH_LONG,
                              gravity: ToastGravity.SNACKBAR,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              webPosition: "center",
                              webBgColor:
                                  "linear-gradient(to left, #252734, #252734)",
                            );
                          }
                          setState(() {
                            loading = false;
                          });
                        },
                        child: const Text(
                          "Sign up",
                          style: TextStyle(color: CustomColor.textWhite),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          ),
          loading ? const LoadingPage() : const SizedBox(),
        ],
      ),
    );
  }
}
