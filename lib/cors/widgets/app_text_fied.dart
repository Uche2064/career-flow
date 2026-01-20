import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextFied extends StatelessWidget {
  const AppTextFied({
    super.key,
    this.label,
    required this.controller,
    this.hintText,
    this.leading,
    this.trailing,
    required this.obscureText,
    this.validator,
    this.required,
    this.onChanged,
  });
  final String? label;
  final TextEditingController controller;
  final String? hintText;
  final Widget? leading;
  final Widget? trailing;
  final bool obscureText;
  final String? Function(String?)? validator;
  final bool? required;
  final Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        label != null
            ? Align(
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    Text(label!),
                    if (required ?? false)
                      Text(" *", style: GoogleFonts.poppins(color: Colors.red)),
                  ],
                ),
              )
            : Gap(0),
        if (label != null) Gap(8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: leading,
            suffixIcon: trailing,
          ),
        ),
      ],
    );
  }
}
