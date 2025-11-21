// ignore_for_file: avoid_print, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_button_two.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_textfield.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  const ResetPasswordScreen({super.key, required this.email});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // Form Key for validation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFF,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(140.h), // Adjust height as needed
        child: AppBar(
          scrolledUnderElevation: 0,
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
                    Image.asset(
                      AppImages.logonew,
                      height: 40.h,
                      width: 40.w,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'WineCrm',
                      style: TextFontStyle.textStyle20PoppinsW600,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 21.w),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(16.0), // Set your desired radius
          ),
          color: AppColor.cFFFFFF,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 36.h),
            child: IntrinsicHeight(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey, // Wrap the form with the key for validation
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Create New Password'.tr,
                        style: TextFontStyle.textStyle16PoppinsW500,
                      ),
                      UIHelper.verticalSpace(40.h),
                      Center(
                        child: Text(
                          'Please enter and confirm your new password.'.tr,
                          style: TextFontStyle.textStyle14c848585EpoppinsW400,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      UIHelper.verticalSpace(30.h),
                      CustomTextField(
                        controller: _passwordController,
                        isPassword: true,
                        hintText: 'Enter Your Password'.tr,
                        borderColor: AppColor.cDFE1E7,
                        backgroundColor: AppColor.cFFFFFF,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password'.tr;
                          }
                          if (value.length < 8) {
                            return 'Password must be at least 8 characters long'
                                .tr;
                          }
                          return null;
                        },
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextField(
                        controller: _confirmPassController,
                        isPassword: true,
                        hintText: 'Confirm New Password'.tr,
                        borderColor: AppColor.cDFE1E7,
                        backgroundColor: AppColor.cFFFFFF,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password'.tr;
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match'.tr;
                          }
                          return null;
                        },
                      ),
                      UIHelper.verticalSpace(162.h),
                      CustomButtonTow(
                        // onTap: () {
                        //   // if (_formKey.currentState?.validate() ?? false) {
                        //   //   // Proceed if validation is successful
                        //   //   NavigationService.navigateTo(Routes.homeScreen);
                        //   // }

                        //   NavigationService.navigateTo(Routes.signinScreen);
                        // },

                        onTap: () async {
                          if (_formKey.currentState!.validate()) {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) =>
                                  loadingIndicatorCircle(context: context),
                            );
                            bool resetPassSuccess =
                                await getResetPasswordRXObj.resetpassword(
                              email: widget.email,
                              password: _passwordController.text.trim(),
                              password_confirmation:
                                  _confirmPassController.text.trim(),
                            );
                            print('Reset pass statu : $resetPassSuccess');
                            Navigator.of(context, rootNavigator: true).pop();

                            if (resetPassSuccess) {
                              NavigationService.navigateToReplacement(
                                  Routes.signinScreen);
                            } else {
                              ToastUtil.showShortToast(
                                  getRegisterRxObj.errorMessage ??
                                      'Forget pass OTP failed'.tr);
                            }
                          }
                        },
                        color: AppColor.primary_color,
                        title: Row(
                          spacing: 7.w,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Send'.tr,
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
      ),
    );
  }
}
