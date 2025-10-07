import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final ShapeBorder shape;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool enabledFeedBack;

  const CustomFloatingActionButton({
    super.key,
    this.shape = const StadiumBorder(),
    required this.icon,
    this.onPressed,
    this.enabledFeedBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: shape,
      onPressed: onPressed,
      enableFeedback: enabledFeedBack,
      child: Icon(icon),
    );
  }
}
