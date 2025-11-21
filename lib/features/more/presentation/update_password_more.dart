import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_textfield.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class UpdatePasswordMore extends StatefulWidget {
  const UpdatePasswordMore({
    super.key,
  });

  @override
  State<UpdatePasswordMore> createState() => _UpdatePasswordMoreState();
}

class _UpdatePasswordMoreState extends State<UpdatePasswordMore> {
  final TextEditingController _oldPassword = TextEditingController();
  final TextEditingController _newPassword = TextEditingController();
  final TextEditingController _confirmNewPassword = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack;
        },
        title: 'Update Password'.tr,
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
            padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      controller: _oldPassword,
                      isPassword: true,
                      hintText: 'Enter Old Password'.tr,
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
                    UIHelper.verticalSpace(16.h),
                    CustomTextField(
                      controller: _newPassword,
                      isPassword: true,
                      hintText: 'Enter New Password'.tr,
                      borderColor: AppColor.cDFE1E7,
                      backgroundColor: AppColor.cFFFFFF,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter new password'.tr;
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters long'
                              .tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(16.h),
                    CustomTextField(
                      controller: _confirmNewPassword,
                      isPassword: true,
                      hintText: 'Confirm New Password'.tr,
                      borderColor: AppColor.cDFE1E7,
                      backgroundColor: AppColor.cFFFFFF,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password'.tr;
                        }
                        if (value != _newPassword.text) {
                          return 'Passwords do not match'.tr;
                        }
                        return null;
                      },
                    ),
                    // CustomTextfieldProduct(
                    //   text: 'Enter old password',
                    // ),
                    // UIHelper.verticalSpace(16.h),
                    // CustomTextfieldProduct(
                    //   text: 'Enter naw password',
                    // ),
                    // UIHelper.verticalSpace(16.h),
                    // CustomTextfieldProduct(
                    //   text: 'Confirm new password',
                    // ),
                    UIHelper.verticalSpace(40.h),
                    CustomSaveButton(
                      btnText: 'Save'.tr,
                      onCall: () async {
                        if (_formKey.currentState!.validate()) {
                          bool updatePassSuccess =
                              await getUpdatePasswordRXObj.updatepassword(
                                  oldPassword: _oldPassword.text.trim(),
                                  newPassword: _newPassword.text.trim(),
                                  confirmNewPassword:
                                      _confirmNewPassword.text.trim());
                          print('Update pass statu : $updatePassSuccess');

                          if (updatePassSuccess) {
                            // NavigationService.navigateToReplacement(
                            //     Routes.signinScreen);
                          } else {
                            ToastUtil.showShortToast(
                                getRegisterRxObj.errorMessage ??
                                    'Update pass failed'.tr);
                          }
                        }
                      },
                    )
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
