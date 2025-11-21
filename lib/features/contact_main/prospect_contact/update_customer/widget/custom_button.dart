import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';


class ContactCustomButtonWidget extends StatelessWidget {
  final VoidCallback onTap;
  final VoidCallback onTap2;
  final String  name1;
  final String  name2;
  final Color? color;
  final TextStyle? textStyleColor;
  const ContactCustomButtonWidget({
    super.key,
    required this.onTap,
    this.color,
    this.textStyleColor, required this.name1, required this.name2, required this.onTap2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 50.w),
            decoration: BoxDecoration(
                color: color?? AppColor.cF3F2FF,
                borderRadius: BorderRadius.circular(10.r)),
            child:
            Text(name1, style: TextFontStyle.headline18c5F57FFpoppinsw600),
          ),
        ),
        UIHelper.horizontalSpace(16.w),
        InkWell(
          onTap:onTap2 ,
          child: Container(

            padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 50.w),
            decoration: BoxDecoration(
                color: color?? AppColor.c5F57FF,
                borderRadius: BorderRadius.circular(10.r)),
            child:
            Text(name2, style: TextFontStyle.headline18cFFFFFFpoppinsw600),
          ),
        ),
      ],
    );
  }
}
