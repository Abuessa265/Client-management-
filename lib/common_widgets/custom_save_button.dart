import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';

class CustomSaveButton extends StatelessWidget {
  final String btnText;
  final Color? btnColor;
  final VoidCallback? onCall;

  const CustomSaveButton(
      {super.key, required this.btnText, this.onCall, this.btnColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCall,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            color: btnColor ?? AppColor.c5F57FF),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              btnText,
              textAlign: TextAlign.center,
              style: TextFontStyle.textStyle20PoppinsW600.copyWith(
                fontSize: 18.sp,
                color: AppColor.cFFFFFF,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
