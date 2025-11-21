import 'package:flutter/material.dart';

class CustomButtonWithRow extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  final Color color;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const CustomButtonWithRow({
    super.key,
    required this.onTap,
    required this.child,
    this.color = Colors.blue,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            child,
          ],
        ),
      ),
    );
  }
}
