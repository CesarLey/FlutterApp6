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
    final isEnabled = onPressed != null;
    
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: isEnabled 
            ? const Color(0xFFE1BEE7) // Lila claro como en la imagen
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Center(
            child: Icon(
              icon,
              color: isEnabled 
                  ? Colors.black87 
                  : Colors.grey.shade600,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}