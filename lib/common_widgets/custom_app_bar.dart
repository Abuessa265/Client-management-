import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onCall;

  const CustomAppBar({super.key, required this.title, this.onCall});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 120.h,
      backgroundColor: AppColor.c5F57FF,
      leading: GestureDetector(
        onTap: onCall,
        child: Padding(
          padding: EdgeInsets.only(left: 12.0),
          child: SvgPicture.asset(AppImages.backbutton),
        ),
      ),
      title: Text(
        title,
        style: TextFontStyle.headline24cFFFFFFpoppinsw600,
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(120.h);
}
