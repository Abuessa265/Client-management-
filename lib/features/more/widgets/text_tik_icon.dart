import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class TextTikIcon extends StatelessWidget {
  final String text;
  const TextTikIcon({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          // Icon(Icons.check, color: AppColor.c12175E, size: 16.sp),
          Image.asset(
            AppImages.checktik,
            height: 20.h,
            width: 20.w,
            color: AppColor.c000000,
          ),
          UIHelper.horizontalSpace(10.h),
          Expanded(
            child: Text(
              text,
              style: TextFontStyle.textStyle13PoppinsW400
                  .copyWith(color: AppColor.c000000),
            ),
          ),
        ],
      ),
    );
  }
}
