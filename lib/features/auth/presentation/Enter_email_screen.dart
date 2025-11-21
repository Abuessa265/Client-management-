// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_button_two.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_textfield.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class RestPasswordScreen extends StatefulWidget {
  const RestPasswordScreen({super.key});
  @override
  State<RestPasswordScreen> createState() => _RestPasswordScreenState();
}

class _RestPasswordScreenState extends State<RestPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFF,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(200.h), // Adjust height as needed
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          centerTitle: true,
          flexibleSpace: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SvgPicture.asset(
                      AppIcons.logo,
                      height: 40.h,
                    ), // Adjust height
                    SizedBox(height: 12),
                    Text(
                      'CRM',
                      style: TextFontStyle.textStyle20PoppinsW600,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      // Your body here,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 21.w),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              16.0,
            ), // Set your desired radius
          ),
          color: AppColor.cFFFFFF,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 36.h),
            child: IntrinsicHeight(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create New Password',
                      style: TextFontStyle.textStyle16PoppinsW500,
                    ),
                    UIHelper.verticalSpace(40.h),
                    Center(
                        child: Text(
                      'Please enter and confirm your new password.',
                      style: TextFontStyle.textStyle14c848585EpoppinsW400,
                      textAlign: TextAlign.center,
                    )),
                    UIHelper.verticalSpace(46.h),
                    CustomTextField(
                      controller: _emailController,
                      isPassword: true,
                      hintText: 'Enter New Password',
                      borderColor: AppColor.cDFE1E7,
                      backgroundColor: AppColor.cFFFFFF,
                    ),
                    UIHelper.verticalSpace(20.h),
                    CustomTextField(
                      controller: _emailController,
                      isPassword: true,
                      hintText: 'Confirm New Password',
                      borderColor: AppColor.cDFE1E7,
                      backgroundColor: AppColor.cFFFFFF,
                    ),
                    UIHelper.verticalSpace(172.h),
                    CustomButtonTow(
                      onTap: () {
                        NavigationService.navigateTo(Routes.homeScreen);
                      },
                      color: AppColor.primary_color,
                      title: Row(
                        spacing: 7.w,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Sign In',
                            style:
                                TextFontStyle.textStyle16PoppinsW500.copyWith(
                              color: AppColor.cFFFFFF,
                            ),
                          ),
                          Icon(Icons.arrow_forward, color: Colors.white),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpace(34.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
