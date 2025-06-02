import 'package:flutter/material.dart';

class CustomFormTextField extends StatelessWidget {
  const CustomFormTextField({
    super.key,
    required this.labelVariable,
    required this.onChange, this.obscure = false,
  });
  final bool obscure;
  final String labelVariable;
  final Function(String) onChange;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscure,
      validator: (data) {
        if (data!.isEmpty) {
          return "This Field is required";
        }
        return null;
      },
      style: TextStyle(color: Colors.white),
      onChanged: onChange,
      decoration: InputDecoration(
        label: Text(labelVariable),
        labelStyle: TextStyle(color: Colors.white),
        //for error field
        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
