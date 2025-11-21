import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController messageController = TextEditingController();
  TextEditingController captchaController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  String currentCaptcha = '';
  bool isCaptchaValid = false;
  final profileData = GetProfileDataRXObj.dataFetcher.value.data;

  @override
  void initState() {
    super.initState();
    _generateCaptcha(); // Generate initial captcha
    // ✅ MODIFIED: Prefill name and email from profile data
    if (profileData != null) {
      nameController.text = profileData?.name ?? '';
      emailController.text = profileData?.email ?? '';
    }
  }

  void _generateCaptcha() {
    setState(() {
      currentCaptcha =
          (Random().nextInt(900000) + 100000).toString(); // 6-digit number
      isCaptchaValid = false; // Reset validation
      captchaController.clear();
    });
  }

  void _validateCaptcha(String value) {
    setState(() {
      isCaptchaValid = value == currentCaptcha;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack();
        },
        title: 'Support'.tr,
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40.r),
              topRight: Radius.circular(40.r),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIHelper.verticalSpace(12.h),
                    Text('Name'.tr,
                        style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                    UIHelper.verticalSpace(8.h),
                    CustomTextFormFieldWidget(
                      maxLines: 1,
                      controller: nameController,
                      readOnly: true,
                      fillColor: AppColor.cFAFAFA,
                      hintTxt: 'Enter Your Name'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name'.tr;
                        } else {
                          return null;
                        }
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text('Email'.tr,
                        style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                    UIHelper.verticalSpace(8.h),
                    CustomTextFormFieldWidget(
                      maxLines: 1,
                      readOnly: true,
                      controller: emailController,
                      fillColor: AppColor.cFAFAFA,
                      hintTxt: 'Enter Your Email'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Email cannot be empty'.tr;
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return 'Please enter a valid email address'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text('Message'.tr,
                        style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                    UIHelper.verticalSpace(8.h),
                    CustomTextFormFieldWidget(
                      keyboard: TextInputType.text,
                      controller: messageController,
                      maxLines: 4,
                      fillColor: AppColor.cFAFAFA,
                      hintTxt: 'Write your message here'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your message'.tr;
                        } else {
                          return null;
                        }
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormFieldWidget(
                            keyboard: TextInputType.number,
                            controller: captchaController,
                            fillColor: AppColor.cFAFAFA,
                            hintTxt: 'Enter Captcha'.tr,
                            onChanged: _validateCaptcha,
                          ),
                        ),
                        UIHelper.horizontalSpace(12.w),

                        // Captcha container with painter
                        Container(
                          height: 60.h,
                          width: 160.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: CustomPaint(
                            size: Size(160.w, 60.h),
                            painter: CaptchaPainter(currentCaptcha),
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(12.h),
                    InkWell(
                        onTap: _generateCaptcha,
                        child: Text(
                          'Refresh Captcha'.tr,
                          style: TextFontStyle.headline14c848585poppinsw400
                              .copyWith(decoration: TextDecoration.underline),
                        )),
                    UIHelper.verticalSpace(12.h),
                    CustomSaveButton(
                      btnText: 'Save'.tr,
                      onCall: () async {
                        if (formKey.currentState!.validate()) {
                          if (!isCaptchaValid) {
                            ToastUtil.showShortToast(
                                'Captcha is incorrect! ❌'.tr);
                            _generateCaptcha();
                            return;
                          }
                          await SupportRxObj.support(
                              name: nameController.text.trim(),
                              email: emailController.text.trim(),
                              content: messageController.text.trim());

                          return;
                        }
                      },
                    ),
                    UIHelper.verticalSpace(20.h)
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

/// Custom painter to draw captcha
class CaptchaPainter extends CustomPainter {
  final String captchaText;
  CaptchaPainter(this.captchaText);

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random();

    // Background
    final bgPaint = Paint()..color = Colors.grey.shade300;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Random noise lines
    final linePaint = Paint()
      ..color = Colors.black26
      ..strokeWidth = 1;
    for (int i = 0; i < 5; i++) {
      final start = Offset(
          random.nextDouble() * size.width, random.nextDouble() * size.height);
      final end = Offset(
          random.nextDouble() * size.width, random.nextDouble() * size.height);
      canvas.drawLine(start, end, linePaint);
    }

    // Random dots
    for (int i = 0; i < 30; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final dotPaint = Paint()..color = Colors.black12;
      canvas.drawCircle(Offset(dx, dy), 1.2, dotPaint);
    }

    // Draw captcha text
    final textPainter = TextPainter(
      text: TextSpan(
        text: captchaText,
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: AppColor.c919EAB,
          fontStyle: FontStyle.italic,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final xCenter = (size.width - textPainter.width) / 2;
    final yCenter = (size.height - textPainter.height) / 2;

    canvas.save();
    final angle = (random.nextDouble() * 0.2) - 0.1; // -0.1 to +0.1 radians
    canvas.translate(
        xCenter + textPainter.width / 2, yCenter + textPainter.height / 2);
    canvas.rotate(angle);
    textPainter.paint(
        canvas, Offset(-textPainter.width / 2, -textPainter.height / 2));
    canvas.restore();
  }

  @override
  bool shouldRepaint(CaptchaPainter oldDelegate) {
    return oldDelegate.captchaText != captchaText;
  }
}
