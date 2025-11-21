import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';

class CustomTextfieldProduct extends StatefulWidget {
  final String text;
  final String? suffixIcon;
  final bool readOnly;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const CustomTextfieldProduct({
    super.key,
    required this.text,
    this.suffixIcon,
    this.readOnly = false,
    this.validator,
    this.controller,
  });

  @override
  // ignore: library_private_types_in_public_api
  _CustomTextfieldProductState createState() => _CustomTextfieldProductState();
}

class _CustomTextfieldProductState extends State<CustomTextfieldProduct> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColor.cFFFFFF,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextFormField(
        controller: widget.controller ?? TextEditingController(),
        readOnly: widget.readOnly,
        validator: widget.validator, // Now valid!
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 22.h),
          fillColor: AppColor.cFFFFFF,
          hintText: widget.text,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          suffixIcon: widget.suffixIcon != null
              ? Image.asset(
                  widget.suffixIcon!,
                  height: 20.h,
                  width: 20.w,
                  fit: BoxFit.scaleDown,
                )
              : null,
        ),
        style: TextFontStyle.textStyle13PoppinsW400,
      ),
    );
  }
}
