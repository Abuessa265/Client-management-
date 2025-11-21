import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/constants/update_customer.dart';
import 'package:thibaudbdx_flutter/helpers/di.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});

  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  bool isEng = true;

  @override
  void initState() {
    super.initState();
    // Read saved language preference when the widget initializes
    // String? savedLanguage = appData.read(kKeyLanguage);
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (savedLanguage == 'fr') {
    //     isEng = false;
    //     Get.updateLocale(Locale('fr', 'FR'));
    //     DioSingleton.instance.updateLanguage('fr');
    //   } else {
    //     isEng = true;
    //     Get.updateLocale(Locale('en', 'US'));
    //     DioSingleton.instance.updateLanguage('en');
    //   }
    // });
    // Force French as default when entering this screen
    isEng = false; // French selected
    Get.updateLocale(const Locale('fr', 'FR'));
    DioSingleton.instance.updateLanguage('fr');
    appData.write(kKeyLanguage, 'fr');
    appData.write(kKeyCountryCode, 'FR');
  }

  void setLanguage(bool status) {
    setState(() {
      isEng = status;
    });

    if (isEng) {
      Get.updateLocale(Locale('en', 'US'));
      appData.write(kKeyLanguage, "en");
      appData.write(kKeyCountryCode, 'US');
    } else {
      Get.updateLocale(Locale('fr', 'FR'));
      appData.write(kKeyLanguage, "fr");
      appData.write(kKeyCountryCode, 'FR');
    }
    DioSingleton.instance.updateLanguage(appData.read(kKeyLanguage));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: UIHelper.kDefaulutPadding()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(35.h),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Welcome to our Community".tr,
                style: TextFontStyle.textStyle24RobotoW600
                    .copyWith(fontSize: 22.sp),
                textAlign: TextAlign.center,
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Center(
              child: Text(
                "Choose a language to get started".tr,
                textAlign: TextAlign.center,
                style: TextFontStyle.headline14c484848poppinsw400,
              ),
            ),
            UIHelper.verticalSpace(24.h),
            GestureDetector(
              onTap: () {
                setLanguage(true);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                height: 48.h,
                width: 343.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: isEng ? AppColor.c1570EF : AppColor.cFFFFFF,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "English".tr,
                      style: TextFontStyle.headline18cFFFFFFpoppinsw600
                          .copyWith(
                              color: isEng == true
                                  ? AppColor.cFFFFFF
                                  : AppColor.c1570EF),
                    ),
                    if (isEng)
                      SvgPicture.asset(
                        AppIcons.tik,
                        color: AppColor.cFFFFFF,
                      )
                  ],
                ),
              ),
            ),
            UIHelper.verticalSpace(16.h),
            GestureDetector(
              onTap: () {
                setLanguage(false);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                height: 48.h,
                width: 343.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: !isEng
                      ? AppColor.c1570EF //.withOpacity(.8)
                      : AppColor.cFFFFFF,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "French".tr,
                      style: TextFontStyle.headline18cFFFFFFpoppinsw600
                          .copyWith(
                              color:
                                  !isEng ? AppColor.cFFFFFF : AppColor.c1570EF),
                    ),
                    if (!isEng)
                      SvgPicture.asset(
                        AppIcons.tik,
                        color: AppColor.cFFFFFF,
                      )
                  ],
                ),
              ),
            ),

            Spacer(),
            CustomCancelButton(
                btnText: 'Cancel'.tr, onCall: () => NavigationService.goBack()),
            UIHelper.verticalSpace(30.h)
            // Spacer(),
            // CustomSaveButton(
            //   btnText: 'Get Started'.tr,
            //   btnColor: AppColor.c5F57FF,
            //   onCall: () {
            //     final hasToken = appData.read(kKeyAccessToken) != null;
            //     if (hasToken) {
            //       NavigationService.navigateTo(Routes.bottomNavBar);
            //     } else {
            //       NavigationService.navigateTo(Routes.signinScreen);
            //     }
            //   },
            // ),
            // UIHelper.verticalSpace(50.h)
          ],
        ),
      )),
    );
  }
}
