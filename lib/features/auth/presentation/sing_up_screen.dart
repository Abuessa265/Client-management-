// ignore_for_file: use_build_context_synchronously

import 'dart:developer' show log;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:google_sign_in/google_sign_in.dart';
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

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool rememberMe = true;
  bool rememberMeError = false;

  //
  ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);

  //Google sign up
  /// Google Sign-In Method
  Future<Map<String, String>?> loginWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(
      scopes: ['email', 'profile'],
    );

    // ensure chooser shows every time
    await googleSignIn.signOut();

    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    // prefer idToken for backend auth
    final token = googleAuth.idToken ?? googleAuth.accessToken;
    if (token == null) {
      throw Exception("No token received from Google Sign-In".tr);
    }

    return {
      "email": googleUser.email,
      "token": token,
    };
  }

  /// Perform login with backend (Google or Email/Pass)
  Future<void> _handleGoogleLogin() async {
    try {
      // show loader
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => loadingIndicatorCircle(context: context),
      );

      final googleData = await loginWithGoogle();

      Navigator.of(context, rootNavigator: true).pop(); // hide loader

      if (googleData == null) return;

      final email = googleData["email"] ?? "";
      final token = googleData["token"] ?? "";

      if (email.isEmpty || token.isEmpty) {
        ToastUtil.showShortToast("Google account error".tr);
        return;
      }

      bool loginSuccess = await LoginGoogleRxObj.loginGoogle(
        provider: 'google',
        token: token,
      );

      if (loginSuccess) {
        NavigationService.navigateToWithArgs(
          Routes.bottomNavBar,
          {'email': email},
        );
      } else {
        ToastUtil.showShortToast(
          getRegisterRxObj.errorMessage ??
              'No account found for this Google email'.tr,
        );
        // force account chooser next time
        await GoogleSignIn().signOut();
        await FirebaseAuth.instance.signOut();
      }
    } catch (e, stack) {
      Navigator.of(context, rootNavigator: true).pop(); // hide loader
      log("Google Sign-In error: $e");
      log("Stack: $stack");
      ToastUtil.showShortToast("Google sign-in failed: $e".tr);
    }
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
                UIHelper.verticalSpace(4.h),
                Text('Sign up to continue'.tr,
                    style: TextFontStyle.textStyle20PoppinsW600),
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
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sign Up'.tr,
                              style: TextFontStyle.textStyle16PoppinsW500,
                            ),
                            UIHelper.verticalSpace(9.h),
                            CustomTextField(
                              key: const Key("name"),
                              controller: _nameController,
                              hintText: 'Enter Your Name'.tr,
                              borderColor: AppColor.cDFE1E7,
                              backgroundColor: AppColor.cFFFFFF,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name'.tr;
                                }
                                return null;
                              },
                            ),
                            UIHelper.verticalSpace(13.h),
                            CustomTextField(
                              key: const Key("email"),
                              controller: _emailController,
                              hintText: 'Enter Your Email'.tr,
                              borderColor: AppColor.cDFE1E7,
                              backgroundColor: AppColor.cFFFFFF,
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your email'.tr;
                                }
                                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}')
                                    .hasMatch(value)) {
                                  return 'Please enter a valid email address'
                                      .tr;
                                }
                                return null;
                              },
                            ),
                            UIHelper.verticalSpace(13.h),
                            CustomTextField(
                              key: const Key("password"),
                              controller: _passwordController,
                              isPassword: true,
                              keyboardType: TextInputType.text,
                              hintText: 'Enter Password'.tr,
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
                            UIHelper.verticalSpace(13.h),
                            CustomTextField(
                              key: const Key("Confirm password"),
                              controller: _confirmPasswordController,
                              isPassword: true,
                              keyboardType: TextInputType.text,
                              hintText: 'Confirm Password'.tr,
                              borderColor: AppColor.cDFE1E7,
                              backgroundColor: AppColor.cFFFFFF,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please confirm your password'.tr;
                                }
                                if (value.length < 8) {
                                  return 'Password must be at least 8 characters long'
                                      .tr;
                                }
                                if (value != _passwordController.text) {
                                  return 'Passwords do not match'.tr;
                                }
                                return null;
                              },
                            ),
                            UIHelper.verticalSpace(26.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          rememberMe = !rememberMe;
                                          rememberMeError =
                                              !rememberMe; // toggle the value
                                        });
                                      },
                                      child: Container(
                                        height: 20.h,
                                        width: 20.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(3.r),
                                          border: Border.all(
                                            color: AppColor.blackColor,
                                            width: 2,
                                          ),
                                        ),
                                        child: Visibility(
                                          visible: rememberMe,
                                          child: FittedBox(
                                            child: Icon(
                                              Icons.check,
                                              color: AppColor.blackColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    UIHelper.horizontalSpace(12.w),
                                  ],
                                ),
                                Flexible(
                                  child: Text(
                                    'I agree to the Terms and Conditions and Privacy Policy'
                                        .tr,
                                    style: TextFontStyle.textStyle14PoppinsW400
                                        .copyWith(
                                            fontFamily: 'Nunito Sans',
                                            color: AppColor.c17242B,
                                            fontWeight: FontWeight.w500),
                                  ),
                                )
                              ],
                            ),
                            if (rememberMeError)
                              Padding(
                                padding: EdgeInsets.only(top: 8.h),
                                child: Text(
                                  "You must agree to the Terms & Conditions".tr,
                                  style: TextStyle(
                                      color: Colors.red, fontSize: 12.sp),
                                ),
                              ),
                            UIHelper.verticalSpace(26.h),
                            CustomButtonTow(
                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  if (!rememberMe) {
                                    setState(() {
                                      rememberMeError = true;
                                    });
                                    return;
                                  }

                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) =>
                                        loadingIndicatorCircle(
                                            context: context),
                                  );

                                  bool registerSuccess =
                                      await getRegisterRxObj.register(
                                    name: _nameController.text.trim(),
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text.trim(),
                                    confPassword:
                                        _confirmPasswordController.text.trim(),
                                  );

                                  Navigator.of(context, rootNavigator: true)
                                      .pop();

                                  if (registerSuccess) {
                                    NavigationService.navigateToWithArgs(
                                        Routes.siginUpVerifyOtp, {
                                      'email': _emailController.text.trim(),
                                    });
                                  } else {
                                    ToastUtil.showShortToast(
                                        getRegisterRxObj.errorMessage ??
                                            'User registration failed'.tr);
                                  }
                                }
                              },
                              color: AppColor.primary_color,
                              title: Row(
                                spacing: 7.w,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Sign Up'.tr,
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
                            UIHelper.verticalSpace(12.h),
                            GestureDetector(
                              onTap: () {
                                NavigationService.navigateTo(
                                    Routes.signinScreen);
                              },
                              child: Center(
                                child: Text(
                                  'Already have an account?'.tr,
                                  style: TextFontStyle
                                      .textStyle14c848585EpoppinsW400,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            UIHelper.verticalSpace(24.h),
                            CustomButtonTow(
                              onTap: _handleGoogleLogin,
                              border:
                                  Border.all(color: AppColor.cDFE1E7, width: 1),
                              color: AppColor.cFFFFFF,
                              title: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppImages.google,
                                    height: 20,
                                    fit: BoxFit.cover,
                                  ),
                                  SizedBox(width: 10.w),
                                  Text('Sign In With Google'.tr,
                                      style: TextFontStyle
                                          .textStyle16c848585EpoppinsW600),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            UIHelper.verticalSpace(20.h),
          ],
        ),
      ),
    );
  }
}
