import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';

class CustomTextContainer extends StatelessWidget {
  final String textAdd;
  const CustomTextContainer({super.key, required this.textAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r), color: AppColor.cF9F9F9),
      child: Center(
          child: Text(textAdd, style: TextFontStyle.textStyle13PoppinsW400)),
    );
  }
}
