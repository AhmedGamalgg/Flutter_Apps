import 'package:chatapp/Screens/Chat_Screen.dart';
import 'package:chatapp/Screens/Cubit/register_cubit/register_cubit.dart';
import 'package:chatapp/Widgets/Custom_Login_button.dart';
import 'package:chatapp/Widgets/Login_TextField_Widget.dart';
import 'package:chatapp/costants.dart';
import 'package:chatapp/utilities/CustomSnackBars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

// ignore: must_be_immutable
class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  //to avoid wrong names

  static String id = 'SignUpPage';

  String? email;

  String? password;

  bool isloading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          isloading = true;
        } else if (state is RegisterSuccess) {
          Navigator.pushNamed(context, ChatScreen.id);
          successSnackBarMessage(
            context,
            message: 'Account created Successfully',
          );
          isloading = false;
        } else if (state is RegisterFailure) {
          errorSnackBarMessage(context, message: state.errMessage);
          isloading = false;
        }
      },
      builder: (context, state) {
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
                                await BlocProvider.of<RegisterCubit>(context).registerUser(
                                  email: email!,
                                  password: password!,
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "have an account? ",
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
      },
    );
  }
}
