import 'package:flutter/material.dart';

class AppElevatedButton extends StatelessWidget {
  const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.iconDirection,
    this.height,
    this.width,
    this.bgColor,
    this.textStyle,
  });

  final VoidCallback onPressed;
  final String text;
  final Widget? icon;
  final IconAlignment? iconDirection;
  final double? height;
  final double? width;
  final Color? bgColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 45,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        iconAlignment: iconDirection ?? IconAlignment.end,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor ?? theme.colorScheme.primary,
        ),
        icon: icon,
        label: Text(
          text,
          style: textStyle ?? theme.textTheme.titleMedium?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
