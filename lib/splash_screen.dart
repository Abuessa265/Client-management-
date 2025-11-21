import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 //import 'package:lottie/lottie.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
 import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              AppImages.new_logo,
              height: 200.h,
              width: 200.w,
            ),
          )

          // Text('Welcome'.tr,
          //     style: TextFontStyle.textStyle16c1B1B1DEinterW600
          //         .copyWith(fontSize: 30.sp)),
          // Center(
          //   child: Text(
          //     'The CRM that speaks Winemaker.'.tr,
          //     style: TextFontStyle.textStyle24RobotoW600
          //         .copyWith(color: AppColor.c6B7280, fontSize: 20.sp),
          //   ),
          // ),
        ],
      ),
    );
  }
}
