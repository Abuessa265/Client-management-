import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:image_picker/image_picker.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_textfield_product.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class UpdateProfileMore extends StatefulWidget {
  const UpdateProfileMore({
    super.key,
  });

  @override
  State<UpdateProfileMore> createState() => _UpdateProfileMoreState();
}

class _UpdateProfileMoreState extends State<UpdateProfileMore> {
  final TextEditingController _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack;
        },
        title: 'Update Profile'.tr,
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
                    CustomTextfieldProduct(
                      controller: _nameController,
                      text: 'Name'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(16.h),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () async {
                        final pickedFile = await _picker.pickImage(
                            source: ImageSource.gallery);
                        if (pickedFile != null) {
                          setState(() {
                            selectedImage = File(pickedFile.path);
                          });
                        }
                        _formKey.currentState?.validate();
                      },
                      child: IgnorePointer(
                        child: CustomTextfieldProduct(
                          readOnly: true,
                          text: selectedImage != null
                              ? 'Image selected'.tr
                              : 'Select Image'.tr,
                          suffixIcon: AppImages.galleryicon,
                          // validator: (_) {
                          //   if (selectedImage == null) {
                          //     return 'Please select an image';
                          //   }
                          //   return null;
                          // },
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(40.h),
                    CustomSaveButton(
                      btnText: 'Save'.tr,
                      onCall: () async {
                        if (_formKey.currentState!.validate()) {
                          await UpdateProfileRxObj.updateProfile(
                            name: _nameController.text.trim(),
                            image: selectedImage,
                          );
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
