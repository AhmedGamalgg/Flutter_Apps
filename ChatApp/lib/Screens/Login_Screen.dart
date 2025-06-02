import 'package:chatapp/Screens/Chat_Screen.dart';
import 'package:chatapp/Screens/Sign_Up_Screen.dart';
import 'package:chatapp/Widgets/Custom_Login_button.dart';
import 'package:chatapp/Widgets/Login_TextField_Widget.dart';
import 'package:chatapp/costants.dart';
import 'package:chatapp/utilities/ErrorSnackBarMessage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});
  static String id = "LoginScreen";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? email;

  String? password;

  bool isloading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isloading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        //image and title column
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kLogo),
                  Text(
                    "Scholar Chat",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      fontStyle: FontStyle.italic,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            //form coulmn with padding
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Log In",
                        style: TextStyle(fontSize: 22, color: Colors.white),
                      ),
                      const SizedBox(height: 15),
                      CustomFormTextField(
                        labelVariable: "Email",
                        onChange: (data) {
                          email = data;
                        },
                      ),
                      const SizedBox(height: 15),
                      CustomFormTextField(
                        obscure: true,
                        labelVariable: "Password",
                        onChange: (data) {
                          password = data;
                        },
                      ),

                      const SizedBox(height: 28),
                      CustomLoginButton(
                        ButtonText: "Log In",
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            isloading = true;
                            setState(() {});
                            try {
                              await logInUser();
                              successSnackBarMessage(
                                context,
                                message: "Loged In Successfully",
                              );
                              Navigator.pushNamed(
                                context,
                                ChatScreen.id,
                                arguments: email,
                              );
                            } on FirebaseAuthException catch (e) {
                              if (e.code == 'user-not-found') {
                                errorSnackBarMessage(
                                  context,
                                  message: "User-not-found",
                                );
                              } else if (e.code == 'wrong-password') {
                                errorSnackBarMessage(
                                  context,
                                  message: "Wrong Password,Try again!",
                                );
                              }
                            }
                          } else {
                            errorSnackBarMessage(
                              context,
                              message: "An error occured, Try again later!",
                            );
                          }
                          isloading = false;
                          setState(() {});
                        },
                      ),

                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "don't have an account? ",
                            style: TextStyle(color: Colors.white),
                          ),
                          GestureDetector(
                            onTap:
                                () => Navigator.pushNamed(
                                  context,
                                  SignUpScreen.id,
                                ),
                            child: Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.white,
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.white,
                                decorationThickness: 2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> logInUser() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
