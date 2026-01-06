import 'package:flutter/material.dart';

class AppElevatedButton extends StatelessWidget {
  const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.iconDirection,
  });

  final VoidCallback onPressed;
  final String text;
  final Widget? icon;
  final IconAlignment? iconDirection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        iconAlignment: iconDirection ?? IconAlignment.end,
        icon: icon,
        label: Text(
          text,
          style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
