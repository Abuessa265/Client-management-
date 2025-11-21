// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // Added form key for validation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            UIHelper.verticalSpace(45.h),
            Column(
              children: [
                Image.asset(
                  AppImages.logonew,
                  height: 40.h,
                  width: 40.w,
                ),
                SizedBox(height: 12),
                Text('WineCrm', style: TextFontStyle.textStyle20PoppinsW600),
              ],
            ),
            UIHelper.verticalSpace(45.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 21.w),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(16.0), // Set your desired radius
                ),
                color: AppColor.cFFFFFF,
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 23.w, vertical: 36.h),
                  child: IntrinsicHeight(
                    child: SingleChildScrollView(
                      child: Form(
                        key:
                            _formKey, // Wrap the form with the key for validation
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Forgot Password'.tr,
                              style: TextFontStyle.textStyle16PoppinsW500,
                            ),
                            UIHelper.verticalSpace(40.h),
                            Center(
                              child: Text(
                                'No worries! Enter your email below and we will send you a code to reset password'
                                    .tr,
                                style: TextFontStyle
                                    .textStyle14c848585EpoppinsW400
                                    .copyWith(height: 1.55.h),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            UIHelper.verticalSpace(30.h),
                            CustomTextField(
                              key: const Key("email"),
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              hintText: 'Enter Your Email'.tr,
                              borderColor: AppColor.cDFE1E7,
                              backgroundColor: AppColor.cFFFFFF,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your email'.tr;
                                }
                                // Email validation
                                String pattern =
                                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                                RegExp regex = RegExp(pattern);
                                if (!regex.hasMatch(value)) {
                                  return 'Please enter a valid email address'
                                      .tr;
                                }
                                return null;
                              },
                            ),
                            UIHelper.verticalSpace(172.h),
                            CustomButtonTow(
                              // onTap: () {
                              //   // if (_formKey.currentState?.validate() ??
                              //   //     false) {
                              //   //   NavigationService.navigateTo(
                              //   //       Routes.siginUpVerifyOtp);
                              //   // }

                              //   NavigationService.navigateTo(
                              //       Routes.forgetPassOtp);
                              // },

                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) =>
                                        loadingIndicatorCircle(
                                            context: context),
                                  );
                                  bool forgetEmailCheck =
                                      await getForgetPassEmailRxObj.forgetEmail(
                                    email: _emailController.text.trim(),
                                  );

                                  Navigator.of(context, rootNavigator: true)
                                      .pop();

                                  if (forgetEmailCheck) {
                                    NavigationService.navigateToWithArgs(
                                        Routes.forgetPassOtp, {
                                      'email': _emailController.text.trim()
                                    });
                                  } else {
                                    ToastUtil.showShortToast(
                                        getRegisterRxObj.errorMessage ??
                                            'Email not found failed'.tr);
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
                                    style: TextFontStyle.textStyle16PoppinsW500
                                        .copyWith(
                                      color: AppColor.cFFFFFF,
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward,
                                      color: Colors.white),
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
          ],
        ),
      ),
    );
  }
}
