import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/location/presentation/new_location.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class TagModel {
  final String name;
  final String? colorHex;

  TagModel({required this.name, this.colorHex});
}

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  String? selectedName;

  // Selected tag values
  String? selectedTagName;
  Color? selectedTagColor;
  List<TagModel> selectedTags = [];
  List<int> tagsid = [];

  bool? isLoaded;
  final _formKey = GlobalKey<FormState>();
  String? latitude;
  String? longitude;

  final phoneNumberController = TextEditingController();
  String fullPhoneNumber = '';
  String countryCode = '+1';

  final contactTypeController = TextEditingController();
  final companyNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final zipCodeController = TextEditingController();
  final emailController = TextEditingController();
  final websiteController = TextEditingController();
  final tagController = TextEditingController();
  final additionalInfoController = TextEditingController();

  @override
  void dispose() {
    contactTypeController.dispose();
    companyNameController.dispose();
    ownerNameController.dispose();
    addressController.dispose();
    cityController.dispose();
    zipCodeController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    websiteController.dispose();
    tagController.dispose();
    additionalInfoController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    getGetTagListRXObj.getAllTagList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: AppBar(
        toolbarHeight: 100.h,
        backgroundColor: AppColor.c5F57FF,
        leading: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: GestureDetector(
            onTap: () {
              NavigationService.goBack();
            },
            child: Transform.scale(
              scale: 2,
              child: SvgPicture.asset(AppImages.backbutton),
            ),
          ),
        ),
        title: Text(
          'Add Contact',
          style: TextFontStyle.headline24cFFFFFFpoppinsw600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(30.h),
              Text('Contact Type',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                readOnly: true,
                controller: contactTypeController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select contact type',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a contact type';
                  }
                  return null;
                },
                suffixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      dropdownColor: Colors.white,
                      icon: SvgPicture.asset(AppImages.arry),
                      value: selectedName,
                      hint: const SizedBox.shrink(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedName = newValue;
                          contactTypeController.text = newValue ?? '';
                        });
                      },
                      items: ['Prospect', 'Customer', 'Inactive']
                          .map((String name) {
                        return DropdownMenuItem<String>(
                          value: name,
                          child: Text(name),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
              UIHelper.verticalSpace(24.h),
              Text('Company Name',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                controller: companyNameController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Company Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Plsease enter company name';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Owner Name',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: ownerNameController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Owner Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter owner name';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),

              Text('Address',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),

              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                controller: addressController,
                fillColor: AppColor.cFAFAFA,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select your location';
                  }
                  return null;
                },
                readOnly: true,
                prefixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: GestureDetector(
                    // onTap: () async {
                    //   setState(() {
                    //     isLoaded = true;
                    //   });

                    //   await Geolocator.requestPermission();
                    //   Geolocator.getCurrentPosition().then((value) {
                    //     setState(() {
                    //       position = value;
                    //       addressController.text =
                    //           '${value.latitude.toStringAsFixed(2)}, ${value.longitude.toStringAsFixed(2)}';
                    //       isLoaded = false;
                    //     });
                    //   });
                    // },

                    ///////////////
                    // onTap: () async {
                    //   final pickedLocation = await Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //       builder: (context) => const NewLocation(),
                    //     ),
                    //   );

                    //   if (pickedLocation != null) {
                    //     setState(() {
                    //       addressController.text =
                    //           '${pickedLocation.latitude.toStringAsFixed(6)}, ${pickedLocation.longitude.toStringAsFixed(6)}';
                    //     });
                    //   }
                    // },

                    ////////////////////
                    onTap: () async {
                      final pickedLocation = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NewLocation(),
                        ),
                      );

                      if (pickedLocation != null &&
                          pickedLocation is Map<String, dynamic>) {
                        setState(() {
                          addressController.text =
                              '${pickedLocation['latitude'].toStringAsFixed(6)}, ${pickedLocation['longitude'].toStringAsFixed(6)}';
                          latitude = pickedLocation['latitude'].toString();
                          longitude = pickedLocation['longitude'].toString();
                        });
                      }
                    },

                    child:
                        SvgPicture.asset(AppIcons.locationblue, height: 16.h),
                  ),
                ),
                hintTxt: 'Address',
              ),

              //............
              UIHelper.verticalSpace(10.h),
              if (isLoaded ?? false) CircularProgressIndicator(),

              //............

              UIHelper.verticalSpace(24.h),
              Text('City', style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                controller: cityController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'City',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please provide your city';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Zip Code',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                keyboard: TextInputType.text,
                controller: zipCodeController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Zip Code',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please provide Zip code ';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Phone Number',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              IntlPhoneField(
                controller: phoneNumberController,
                initialCountryCode: 'US',
                showCountryFlag: true,
                dropdownIcon:
                    Icon(Icons.arrow_drop_down, color: AppColor.c292D32),
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '+10000000000000',
                  hintStyle: TextFontStyle.headline14c848585poppinsw400,
                  filled: true,
                  fillColor: AppColor.cFAFAFA,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                dropdownIconPosition: IconPosition.trailing,
                disableLengthCheck: true,
                onCountryChanged: (country) {
                  setState(() {
                    countryCode = '+${country.dialCode}';
                  });
                },
                onChanged: (phone) {
                  setState(() {
                    String rawNumber =
                        phone.number.replaceAll(RegExp(r'\D'), '');
                    fullPhoneNumber = '$countryCode$rawNumber';
                  });
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Email', style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                controller: emailController,
                prefixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: SvgPicture.asset(AppImages.email, height: 16.h),
                ),
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Email',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Provide valid email address';
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Website',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                controller: websiteController,
                keyboard: TextInputType.url,
                prefixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: SvgPicture.asset(AppImages.wibisite, height: 16.h),
                ),
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Website',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please provide your Website';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Add Tag',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),

              /////////////////
              UIHelper.verticalSpace(10.h),
              Container(
                decoration: BoxDecoration(
                  color: AppColor.cDFE1E6, // very light purple background
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                title: Text('Choose an Option'),
                                content: SizedBox(
                                  height: 300.h,
                                  width: double.maxFinite,
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: StreamBuilder(
                                          stream:
                                              getGetTagListRXObj.dataFetcher,
                                          builder: (context, snapshot) {
                                            if (snapshot.connectionState ==
                                                ConnectionState.waiting) {
                                              return Center(
                                                child:
                                                    CircularProgressIndicator(
                                                  color: AppColor.c5F57FF,
                                                ),
                                              );
                                            } else if (snapshot.hasError) {
                                              return Center(
                                                child: Text(
                                                    'Error: ${snapshot.error}'),
                                              );
                                            } else if (!snapshot.hasData ||
                                                snapshot.data?.data?.data
                                                        ?.data ==
                                                    null) {
                                              return Center(
                                                child: Text('No tags found'),
                                              );
                                            }

                                            final tagList = snapshot
                                                .data!.data!.data!.data!;
                                            return ListView.builder(
                                              itemCount: tagList.length,
                                              itemBuilder: (context, index) {
                                                final tagData = tagList[index];

                                                final tagModel = TagModel(
                                                  name:
                                                      tagData.name ?? 'No Name',
                                                  colorHex: tagData.color,
                                                );

                                                final alreadySelected =
                                                    selectedTags.any((tag) =>
                                                        tag.name ==
                                                        tagModel.name);

                                                return InkWell(
                                                  onTap: () {
                                                    if (!alreadySelected) {
                                                      setState(() {
                                                        selectedTags
                                                            .add(tagModel);
                                                        tagController.text =
                                                            tagModel.name;
                                                        tagsid.add(tagData.id!);
                                                        log('Selected tag ID: ${tagData.id}');
                                                        log('Selected tag ID: ${tagsid.toString()}');
                                                      });
                                                    }
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Container(
                                                    height: 60.h,
                                                    margin: EdgeInsets.only(
                                                        bottom: 8.h),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20.r),
                                                      border: Border.all(
                                                          color:
                                                              AppColor.cD4D4D4),
                                                      color: AppColor.cF9F9F9,
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(8.0),
                                                      child: Row(
                                                        children: [
                                                          ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        30),
                                                            child: Container(
                                                              color: tagData
                                                                          .color !=
                                                                      null
                                                                  ? Color(int.parse(
                                                                      '0xFF${tagData.color!.substring(1)}'))
                                                                  : AppColor
                                                                      .c5F57FF,
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          20,
                                                                      vertical:
                                                                          4),
                                                              child: Text(
                                                                tagData.name ??
                                                                    'No Name',
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: SvgPicture.asset(
                          AppIcons.arrowdown,
                          height: 20.h,
                          width: 20.w,
                          color: AppColor.c000000,
                        ),
                      ),
                      UIHelper.horizontalSpace(10.w),

                      /// Show all selected tags
                      Expanded(
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: selectedTags.map((tag) {
                            final tagColor = tag.colorHex != null
                                ? Color(int.parse(
                                    '0xFF${tag.colorHex!.substring(1)}'))
                                : AppColor.c00E592;

                            return Container(
                              decoration: BoxDecoration(
                                color: tagColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    tag.name,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedTags.removeWhere(
                                            (t) => t.name == tag.name);
                                      });
                                    },
                                    child: Icon(
                                      Icons.close,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(24.h),
              Text('Additional Information',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                keyboard: TextInputType.text,
                controller: additionalInfoController,
                maxLines: 5,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Write your information here',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Write your information';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(34.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: CustomCancelButton(btnText: 'Cancel')),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: CustomSaveButton(
                      btnText: 'Save',
                      onCall: () async {
                        if (_formKey.currentState!.validate()) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                                loadingIndicatorCircle(context: context),
                          );

                          bool createCustomerSuccess =
                              await createcustomerApiObj.customerCreate(
                            contact_type:
                                contactTypeController.text.trim().toLowerCase(),
                            company_name: companyNameController.text.trim(),
                            owner_name: ownerNameController.text.trim(),
                            address: addressController.text.trim(),
                            city: cityController.text.trim(),
                            zip_code: zipCodeController.text.trim(),
                            phone: int.tryParse(fullPhoneNumber) ?? 0,
                            email: emailController.text.trim(),
                            website: websiteController.text.trim(),
                            latitude: latitude ?? '',
                            longitude: longitude ?? '',
                            description: additionalInfoController.text.trim(),
                            tagsid: tagsid,
                          );

                          // ignore: use_build_context_synchronously
                          Navigator.of(context, rootNavigator: true).pop();

                          if (createCustomerSuccess) {
                            NavigationService.goBack();
                          } else {
                            ToastUtil.showShortToast(
                                getRegisterRxObj.errorMessage ??
                                    'Contact create failed');
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(20.h)
            ],
          ),
        ),
      ),
    );
  }
}
