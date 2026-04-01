import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    required this.icon,
    required this.onPressed, required this.backgroundColor,
  });

  final Icon icon;
  final VoidCallback onPressed;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(backgroundColor: backgroundColor),
      color: Colors.black12,
      onPressed: onPressed,
      icon: icon,
    );
  }
}
