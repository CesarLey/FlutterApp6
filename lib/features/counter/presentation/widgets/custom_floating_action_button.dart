import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final ShapeBorder shape;
  final bool enabledFeedBack;
  final String? tooltip;

  const CustomFloatingActionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.shape = const CircleBorder(),
    this.enabledFeedBack = true,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: shape,
      onPressed: onPressed,
      enableFeedback: enabledFeedBack,
      tooltip: tooltip,
      child: Icon(icon),
    );
  }
}