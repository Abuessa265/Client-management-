import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';

class CustomAppbarOne extends StatelessWidget {
  final String title;
  final double height;
  final VoidCallback onCall;

  const CustomAppbarOne({
    super.key,
    required this.title,
    this.height = 197,
    required this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.c5F57FF,
      centerTitle: true,
      leading: Padding(
        padding: EdgeInsets.only(left: 15.w),
        child: GestureDetector(
          onTap: onCall,
          child: ClipOval(
            child: SvgPicture.asset(
              AppImages.backbutton,
            ),
          ),
        ),
      ),
      title: Text(
        title, // Now using the passed title
        style: TextFontStyle.textStyle24PoppinsW700,
      ),
      // Optional: Add actions if needed
    );
  }
}
