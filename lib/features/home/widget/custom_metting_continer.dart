import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class CustomCardWidget extends StatelessWidget {
  final String title;
  final Widget icon;
  final String subtitle1;
  final String subtitle2;
  final Color sideColor;

  const CustomCardWidget({
    super.key,
    required this.title,
    required this.subtitle1,
    required this.subtitle2,
    this.sideColor = Colors.red,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 11.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Side color line
          Container(
            height: 50,
            width: 4,
            decoration: BoxDecoration(
              color: AppColor.c464EFF,
              borderRadius: BorderRadius.circular(11.r),
            ),
          ),
          UIHelper.horizontalSpace(10.w),

          // Title, icon, and subtitles
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(title,
                          style: TextFontStyle.headline14c484848poppinsw400
                              .copyWith(
                            color: AppColor.c2C406E,
                          )),
                    ),
                    icon,
                  ],
                ),
                UIHelper.verticalSpace(8.h),
                Row(
                  children: [
                    Text(
                      subtitle1,
                      style: TextFontStyle.textStyle12c12175EpoppinsW400
                          .copyWith(color: AppColor.c9AA8CC7),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Text(
                      subtitle2,
                      style: TextFontStyle.textStyle12c12175EpoppinsW400
                          .copyWith(color: AppColor.c9AA8CC7),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
