import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';

class CustomCancelButton extends StatelessWidget {
  final String btnText;
  final VoidCallback? onCall;

  const CustomCancelButton({super.key, required this.btnText, this.onCall});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCall,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r), color: AppColor.cF3F2FF),
        child: Center(
          child: Text(
            btnText,
            textAlign: TextAlign.center,
            style: TextFontStyle.textStyle20PoppinsW600.copyWith(
              fontSize: 18.sp,
              color: AppColor.c5F57FF,
            ),
          ),
        ),
      ),
    );
  }
}
