import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onTap;
  final Color? color;
  final Color? textColor;

  const CalculatorButton({
    super.key,
    required this.text,
    this.icon,
    required this.onTap,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = ButtonStyle(
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.resolveWith<Color?>((
        Set<WidgetState> states,
      ) {
        if (states.contains(WidgetState.pressed)) {
          return Colors.white.withValues(alpha: 0.2);
        }
        // Handle Hovered and Focused states
        if (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused)) {
          return Colors.white.withValues(
            alpha: 0.05,
          ); // Low opacity white for hover
        }
        return null;
      }),
      shape: WidgetStateProperty.all(
        const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      minimumSize: WidgetStateProperty.all(Size.infinite),
    );

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 0.5),
        color: color ?? const Color(0xFF1A1A1A),
      ),
      child: icon != null
          ? IconButton(
              onPressed: onTap,
              icon: Icon(icon, color: textColor ?? Colors.white),
              style: buttonStyle,
            )
          : TextButton(
              onPressed: onTap,
              style: buttonStyle,
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 28,
                  color: textColor ?? Colors.white,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
    );
  }
}
