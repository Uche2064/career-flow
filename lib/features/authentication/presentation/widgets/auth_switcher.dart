import 'package:flutter/material.dart';

class AuthSwitcher extends StatelessWidget {
  const AuthSwitcher({
    super.key,
    required this.theme,
    required this.text,
    required this.onTap,
    required this.isActive,
  });

  final ThemeData theme;
  final String text;
  final Function()? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 55, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: isActive ? Colors.white : Colors.transparent,
        ),
        child: Text(
          text,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isActive ? theme.primaryColor : Colors.black,
          ),
        ),
      ),
    );
  }
}
