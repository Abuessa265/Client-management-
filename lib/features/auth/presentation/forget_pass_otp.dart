// ignore_for_file: unused_local_variable, use_build_context_synchronously

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:pinput/pinput.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_button_two.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ForgetPassOtp extends StatefulWidget {
  final String email;
  const ForgetPassOtp({super.key, required this.email});

  @override
  State<ForgetPassOtp> createState() => _ForgetPassOtpState();
}

class _ForgetPassOtpState extends State<ForgetPassOtp> {
  final TextEditingController otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // FormKey for validation
  bool _isOtpValid = true; // To track OTP validity for border color
  int _seconds = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _seconds = 60;
    _timer?.cancel(); // cancel previous timer if exists
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

  void _onResendCodeTap() {
    _startCountdown(); // restart countdown
    // You can trigger your resend logic here (API call, etc.)
  }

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
                              'Verify Account'.tr,
                              style: TextFontStyle.textStyle16PoppinsW500,
                            ),
                            UIHelper.verticalSpace(16.h),
                            Center(
                              child: Pinput(
                                length: 4,
                                controller: otpController,
                                defaultPinTheme: PinTheme(
                                  width: 60,
                                  height: 56,
                                  textStyle: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: _isOtpValid
                                          ? AppColor.cDFE1E7
                                          : Colors.red, // Check validity
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onCompleted: (pin) {
                                  if (kDebugMode) {
                                    print('Entered OTP: $pin');
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    setState(() {
                                      _isOtpValid = false;
                                    });
                                    return 'Please enter the OTP'.tr;
                                  }
                                  if (value.length < 4) {
                                    setState(() {
                                      _isOtpValid = false;
                                    });
                                    return 'OTP must be 4 digits'.tr;
                                  }
                                  setState(() {
                                    _isOtpValid = true;
                                  });
                                  return null;
                                },
                              ),
                            ),
                            UIHelper.verticalSpace(46.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Didn’t Receive Code? '.tr,
                                  style: TextFontStyle
                                      .textStyle14c848585EpoppinsW400,
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    _onResendCodeTap();

                                    bool signUpResendOtpSuccess =
                                        await getResendOtpRxObj.resendotp(
                                      email: widget.email,
                                      // otp: otpController.text.trim(),
                                    );
                                  },
                                  child: Text(
                                    'Resend Code'.tr,
                                    style: TextFontStyle
                                        .textStyle14c848585EpoppinsW400
                                        .copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                      decoration:
                                          TextDecoration.underline, // optional
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Center(
                              child: Text(
                                'Resend Code in 00 :${_seconds.toString().padLeft(2, '0')}'.tr,
                                style: TextFontStyle
                                    .textStyle14c848585EpoppinsW400,
                              ),
                            ),
                            UIHelper.verticalSpace(112.h),
                            CustomButtonTow(
                              // onTap: () async {
                              //   if (_formKey.currentState!.validate()) {
                              //     // NavigationService.navigateTo(
                              //     //     Routes.resetPasswordScreen);

                              //   }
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
                                  bool forgetPassOtpSuccess =
                                      await getforgetPassOtpRXObj.forgetpassotp(
                                    email: widget.email,
                                    otp: otpController.text.trim(),
                                  );

                                  Navigator.of(context, rootNavigator: true)
                                      .pop();

                                  if (forgetPassOtpSuccess) {
                                    NavigationService.navigateToWithArgs(
                                        Routes.resetPasswordScreen,
                                        {'email': widget.email});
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
                                    'Reset Password'.tr,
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
