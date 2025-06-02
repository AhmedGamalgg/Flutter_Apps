import 'package:flutter/material.dart';

class CustomLoginButton extends StatelessWidget {
  const CustomLoginButton({super.key,required this.ButtonText,required this.onTap});
   final String ButtonText;
  final VoidCallback?onTap;
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 43,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        child: Text(
          ButtonText,
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),
      ),
    );
  }
}
