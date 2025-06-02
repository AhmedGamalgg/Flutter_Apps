import 'package:chatapp/Screens/Chat_Screen.dart';
import 'package:chatapp/Widgets/Custom_Login_button.dart';
import 'package:chatapp/Widgets/Login_TextField_Widget.dart';
import 'package:chatapp/costants.dart';
import 'package:chatapp/utilities/ErrorSnackBarMessage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});
  //to avoid wrong names

  static String id = 'SignUpPage';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
                        "Sign Up",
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
                        ButtonText: "Register",
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            isloading = true;
                            setState(() {});
                            try {
                              await registerUser();
                              Navigator.pushNamed(
                                context,
                                ChatScreen.id,
                                arguments: email,
                              );
                              successSnackBarMessage(
                                context,
                                message:
                                    "Account created successfully,Congrats! :) ",
                              );
                            } on FirebaseAuthException catch (e) {
                              if (e.code == 'weak-password') {
                                errorSnackBarMessage(
                                  context,
                                  message: 'The password provided is too weak.',
                                );
                              } else if (e.code == 'email-already-in-use') {
                                errorSnackBarMessage(
                                  context,
                                  message:
                                      'The account already exists for this email.',
                                );
                              } else if (e.code == "invalid-email") {
                                errorSnackBarMessage(
                                  context,
                                  message:
                                      'The email address is badly formatted.',
                                );
                              }
                            } catch (e) {
                              errorSnackBarMessage(
                                context,
                                message: e.toString(),
                              );
                            }

                            isloading = false;
                            setState(() {});
                          } else {
                            errorSnackBarMessage(
                              context,
                              message: "An error occured, try again later!",
                            );
                          }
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
                            onTap: () => Navigator.pop(context),
                            child: Text(
                              "Log In",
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

  Future<void> registerUser() async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
