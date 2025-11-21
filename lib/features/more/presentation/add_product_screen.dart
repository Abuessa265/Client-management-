import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_dropdown_widgets.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_textfield_product.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController wineNameController = TextEditingController();
  TextEditingController cuveeController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController colorController = TextEditingController();
  TextEditingController soilTypeController = TextEditingController();
  TextEditingController grapeController = TextEditingController();
  TextEditingController harvestAgeingController = TextEditingController();
  TextEditingController foodController = TextEditingController();
  TextEditingController tastingNotesController = TextEditingController();
  TextEditingController awardsController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  File? selectedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Add Product'.tr,
        onCall: () {
          NavigationService.goBack;
        },
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40.r),
              topLeft: Radius.circular(40.r),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                autovalidateMode:
                    AutovalidateMode.onUserInteraction, // Add this line
                child: Column(
                  children: [
                    UIHelper.verticalSpace(20.h),
                    Text(
                      'General Information'.tr,
                      style: TextFontStyle.headline18c3F3B3Bpoppinsw500,
                    ),
                    UIHelper.verticalSpace(20.h),
                    CustomTextfieldProduct(
                      controller: wineNameController,
                      text: 'Wine name'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter wine name'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: cuveeController,
                      text: 'Cuvee'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter cuvee'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomDropdownWidgets(
                      items: ['Application', 'AOC', 'IGP'],
                      onChanged: (String selectedValue) {
                        setState(() {
                          typeController.text = selectedValue;
                        });
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: colorController,
                      text: 'COLOR'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter color'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: soilTypeController,
                      text: 'Soil Type'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter soil type'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: grapeController,
                      text: 'Grape Varieties'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please grape varieties'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: harvestAgeingController,
                      text: 'Harvest and Ageing'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please harvest and ageing'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: foodController,
                      text: 'Food Pairings'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter food pairing'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: tastingNotesController,
                      text: 'Tasting Notes'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter tasting notes'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    GestureDetector(
                      behavior: HitTestBehavior
                          .opaque, // ensure the entire area of the widgets is tappable,even ti the child is transparent
                      onTap: () async {
                        final pickedFile = await _picker.pickImage(
                            source: ImageSource.gallery);
                        if (pickedFile != null) {
                          setState(() {
                            selectedImage = File(pickedFile.path);
                          });
                          // Re-validate the form to hide the error message
                          _formKey.currentState?.validate();
                        }
                      },
                      child: IgnorePointer(
                        //if it don't use then GestureDetector it will not work
                        child: CustomTextfieldProduct(
                          readOnly: true,
                          text: selectedImage != null
                              ? 'Image Selected'.tr
                              : 'Select Image'.tr,
                          suffixIcon: AppImages.galleryicon,
                          validator: (_) {
                            if (selectedImage == null) {
                              return 'Please select an image'.tr;
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: awardsController,
                      text: 'Awards'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter awards'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: companyNameController,
                      text: 'Company name'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter company name'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: addressController,
                      text: 'Address/City'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter address/city'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: phoneController,
                      text: 'Phone Number'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter phone number'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: emailController,
                      text: 'Email'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter email'.tr;
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return 'Enter a valid email'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    CustomTextfieldProduct(
                      controller: websiteController,
                      text: 'Website'.tr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter valid website'.tr;
                        }
                        return null;
                      },
                    ),
                    UIHelper.verticalSpace(56.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: CustomCancelButton(
                                btnText: 'Cancel'.tr,
                                onCall: () {
                                  NavigationService.goBack;
                                })),
                        UIHelper.horizontalSpace(12.w),
                        Expanded(
                          child: CustomSaveButton(
                            btnText: 'Save'.tr,
                            onCall: () async {
                              if (_formKey.currentState!.validate()) {
                                await addProductRxObj.addprodct(
                                  wine_name: wineNameController.text,
                                  cuvee: cuveeController.text,
                                  type: typeController.text,
                                  color: colorController.text,
                                  soil_type: soilTypeController.text,
                                  //grapeVarieties: grapeController.text,
                                  harvest_ageing: harvestAgeingController.text,
                                  food: foodController.text,
                                  tasting_notes: tastingNotesController.text,
                                  awards: awardsController.text,
                                  company_name: companyNameController.text,
                                  address: addressController.text,
                                  phone: phoneController.text,
                                  email: emailController.text,
                                  website: websiteController.text,
                                  image: selectedImage,
                                );
                                bool result =
                                    await getProductRxObj.getAllProductList();
                                if (result) {
                                  NavigationService.goBack;
                                }
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(50.h)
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
