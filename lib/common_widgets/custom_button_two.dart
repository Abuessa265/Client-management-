import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButtonTow extends StatelessWidget {
  final Widget title;
  final BorderRadius? radius;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final void Function()? onTap;
  final TextStyle? style;
  final BoxBorder? border;
  const CustomButtonTow({
    super.key,
    required this.title,
    this.radius,
    this.padding,
    this.color,
    this.onTap,
    this.style,
    this.border,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: color ?? Colors.blue,
          borderRadius: radius ?? BorderRadius.circular(11.r),
          border: border,
        ),
        child: Center(
          child: title,
        ),
      ),
    );
  }
}
