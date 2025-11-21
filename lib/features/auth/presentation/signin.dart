import 'dart:developer' show log;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool rememberme = true;

  Future<Map<String, String>?> loginWithGoogle() async {
    final GoogleSignIn googleSignIn =
        GoogleSignIn(scopes: ['email', 'profile']);

    await googleSignIn.signOut(); // force chooser
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    // Google credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Firebase login
    final userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

    // ✅ প্রথমে accessToken চেষ্টা করো
    String? token = googleAuth.accessToken;

    // ✅ যদি accessToken null হয় তবে Firebase ID token ব্যবহার করো
    token ??= await userCredential.user?.getIdToken();

    if (token == null) {
      throw Exception("No valid token received from Google/Firebase");
    }

    log("Final Token: $token");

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
        ToastUtil.showShortToast("Google account error");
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
          'No account found for this Google email',
        );
        // force account chooser next time
        await GoogleSignIn().signOut();
        await FirebaseAuth.instance.signOut();
      }
    } catch (e, stack) {
      Navigator.of(context, rootNavigator: true).pop(); // hide loader
      log("Google Sign-In error: $e");
      log("Stack: $stack");
      ToastUtil.showShortToast("Google sign-in failed: $e");
    }
  }

  Future<void> _handleEmailLogin() async {
    if (_formKey.currentState!.validate()) {
      // show loader
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => loadingIndicatorCircle(context: context),
      );

      bool loginSuccess = await getLoginRxObj.login(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      Navigator.of(context, rootNavigator: true).pop(); // hide loader

      if (loginSuccess) {
        NavigationService.navigateToWithArgs(
          Routes.bottomNavBar,
          {'email': _emailController.text.trim()},
        );
      } else {
        ToastUtil.showShortToast(
          getRegisterRxObj.errorMessage ?? 'Login failed',
        );
      }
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
            Text(
              'Sign In'.tr,
              style: TextFontStyle.textStyle20PoppinsW600.copyWith(
                fontSize: 32.sp,
              ),
            ),
            UIHelper.verticalSpace(45.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 21.w),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                color: AppColor.cFFFFFF,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 23.w,
                    vertical: 36.h,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        /// Google Sign-In
                        CustomButtonTow(
                          onTap: _handleGoogleLogin,
                          border: Border.all(color: AppColor.cDFE1E7, width: 1),
                          color: AppColor.cFFFFFF,
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(AppImages.google,
                                  height: 20, fit: BoxFit.cover),
                              SizedBox(width: 10.w),
                              Text(
                                'Sign In With Google'.tr,
                                style: TextFontStyle
                                    .textStyle16c848585EpoppinsW600
                                    .copyWith(fontSize: 14.sp),
                              ),
                            ],
                          ),
                        ),
                        UIHelper.verticalSpace(24.h),

                        /// Divider OR
                        Row(
                          children: [
                            Expanded(
                                child: Container(
                                    height: 1, color: AppColor.cA9AAAA)),
                            Text('OR'.tr,
                                style: TextFontStyle
                                    .textStyle16c848585EpoppinsW600),
                            Expanded(
                                child: Container(
                                    height: 1, color: AppColor.cA9AAAA)),
                          ],
                        ),
                        UIHelper.verticalSpace(24.h),

                        /// Email Field
                        CustomTextField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email cannot be empty'.tr;
                            }
                            if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                .hasMatch(value)) {
                              return 'Please enter a valid email address'.tr;
                            }
                            return null;
                          },
                          keyboardType: TextInputType.emailAddress,
                          controller: _emailController,
                          hintText: 'youremail@gmail.com'.tr,
                          borderColor: AppColor.cDFE1E7,
                          backgroundColor: AppColor.cFFFFFF,
                        ),
                        UIHelper.verticalSpace(26.h),

                        /// Password Field
                        CustomTextField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password cannot be empty'.tr;
                            }
                            if (value.length < 8) {
                              return 'Password must be at least 8 characters'
                                  .tr;
                            }
                            return null;
                          },
                          keyboardType: TextInputType.visiblePassword,
                          controller: _passwordController,
                          isPassword: true,
                          hintText: 'Enter Password'.tr,
                          borderColor: AppColor.cDFE1E7,
                          backgroundColor: AppColor.cFFFFFF,
                        ),
                        UIHelper.verticalSpace(26.h),

                        /// Remember Me + Forgot
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                InkWell(
                                  onTap: () => setState(() {
                                    rememberme = !rememberme;
                                  }),
                                  child: Container(
                                    height: 20.h,
                                    width: 20.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3.r),
                                      border: Border.all(
                                          color: AppColor.blackColor),
                                    ),
                                    child: Visibility(
                                      visible: rememberme,
                                      child: Icon(Icons.check,
                                          size: 16, color: AppColor.blackColor),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(12.w),
                                Text('Remember me'.tr,
                                    style: TextFontStyle
                                        .textStyle16c848585EpoppinsW600
                                        .copyWith(fontSize: 14.sp)),
                              ],
                            ),
                            UIHelper.horizontalSpace(20.w),
                            Expanded(
                              child: InkWell(
                                onTap: () => NavigationService.navigateTo(
                                    Routes.forgotPasswordScreen),
                                child: Text(
                                  'Forgot Password?'.tr,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextFontStyle.textStyle14nunitoSansW400
                                      .copyWith(
                                    color: AppColor.c848585,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpace(26.h),

                        /// Email Login Button
                        CustomButtonTow(
                          onTap: _handleEmailLogin,
                          color: AppColor.primary_color,
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Sign In'.tr,
                                style: TextFontStyle.textStyle16PoppinsW500
                                    .copyWith(color: AppColor.cFFFFFF),
                              ),
                              SizedBox(width: 7.w),
                              Icon(Icons.arrow_forward, color: Colors.white),
                            ],
                          ),
                        ),
                        UIHelper.verticalSpace(12.h),

                        /// Go to Sign Up
                        GestureDetector(
                          onTap: () =>
                              NavigationService.navigateTo(Routes.singUpScreen),
                          child: Center(
                            child: Text(
                              'Don’t have an account?'.tr,
                              style:
                                  TextFontStyle.textStyle14c848585EpoppinsW400,
                            ),
                          ),
                        ),
                      ],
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
