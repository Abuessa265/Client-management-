// ignore_for_file: non_constant_identifier_names, deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_searchfield_widget.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientTastingStatusScreen extends StatefulWidget {
  const ClientTastingStatusScreen({super.key});
  @override
  State<ClientTastingStatusScreen> createState() =>
      _ClientTastingStatusScreenState();
}

class _ClientTastingStatusScreenState extends State<ClientTastingStatusScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController decsController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  List<dynamic> selectedProductList = [];
  final customer_id =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;
  final companyName = GetCustomerContactClientDetailsRXObj
      .dataFetcher.value.data!.customer!.companyName;
  String searchQuery = "";

  DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        _dateController.text = "${selectedDate.toLocal()}".split(' ')[0];
      });
    }
  }

  TimeOfDay selectedTime = TimeOfDay.now();
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
        final formattedTime =
            '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00';
        _timeController.text = formattedTime;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    nameController.text = companyName ?? "No company name";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack;
        },
        title: 'Tasting Status'.tr,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(20.h),
              Text('Tasting with'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: nameController,
                readOnly: true,
                maxLines: 1,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Enter your tasting name'.tr,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter Contact'.tr;
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(20.h),
              Text('Date'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                readOnly: true,
                maxLines: 1,
                controller: _dateController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select Date'.tr,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter date'.tr;
                  }
                  return null;
                },
                suffixIcon: Transform.scale(
                  scale: 0.60,
                  child: GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Image.asset(
                      AppImages.clender,
                      height: 20.h,
                    ),
                  ),
                ),
              ),
              UIHelper.verticalSpace(24.h),
              Text('Time'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                maxLines: 1,
                readOnly: true,
                controller: _timeController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select Time'.tr,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter time'.tr;
                  }
                  return null;
                },
                suffixIcon: Padding(
                  padding: const EdgeInsets.symmetric(),
                  child: GestureDetector(
                    onTap: () => _selectTime(context),
                    child: Transform.scale(
                        scale: 1.2, child: Icon(Icons.access_time_sharp)),
                  ),
                ),
              ),
              UIHelper.verticalSpace(25.h),
              Text('Tasting Description'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: decsController,
                maxLines: 3,
                keyboard: TextInputType.text,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Tasting Description'.tr,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter description'.tr;
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text('Select Product'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500
                      .copyWith(color: AppColor.c262525)),
              UIHelper.verticalSpace(11.h),
              // 🔹 Search bar
              CustomSearchFieldWidget(
                controller: searchController,
                hintText: "Search product...".tr,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase();
                  });
                },
              ),

              UIHelper.verticalSpace(11.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 11.h),
                decoration: BoxDecoration(color: AppColor.cFAFAFA),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 220.h,
                        child: StreamBuilder(
                          stream: getProductRxObj.allProductListStream,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            }
                            if (snapshot.hasError) {
                              return Center(
                                child: Text('Error : ${snapshot.error}'),
                              );
                            }
                            final products = snapshot.data?.data?.data ?? [];
                            // 🔹 Apply search filter
                            final filteredProducts = products.where((product) {
                              final name =
                                  product.wineName?.toLowerCase() ?? "";
                              return name.contains(searchQuery);
                            }).toList();

                            if (filteredProducts.isEmpty) {
                              return Center(
                                child: Text('No product found.'.tr),
                              );
                            }
                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              itemCount: filteredProducts.length,
                              itemBuilder: (context, index) {
                                final productData = filteredProducts[index];
                                final isSelected = selectedProductList
                                    .contains(productData.id);
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (isSelected) {
                                        selectedProductList
                                            .remove(productData.id);
                                      } else {
                                        selectedProductList.add(productData.id);
                                      }
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.r),
                                      color: isSelected
                                          ? AppColor.c5F57FF.withOpacity(0.3)
                                          : AppColor.cFAFAFA,
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColor.c5F57FF
                                            : Colors.transparent,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 9.h, vertical: 15.h),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            productData.wineName!,
                                            style: TextFontStyle
                                                .textStyle14PoppinsW400
                                                .copyWith(
                                                    color: AppColor.c000000),
                                          ),
                                          Icon(
                                            CupertinoIcons
                                                .check_mark_circled_solid,
                                            color: isSelected
                                                ? Colors.green
                                                : Colors.grey.shade300,
                                            size: 22.h,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (_, __) =>
                                  UIHelper.verticalSpace(6.h),
                            );
                          },
                        ),
                      ),
                      UIHelper.verticalSpace(10.h),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomCancelButton(
                      btnText: 'Cancel'.tr,
                      onCall: () => NavigationService.goBack,
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: CustomSaveButton(
                      btnText: 'Save'.tr,
                      onCall: () async {
                        if (_formKey.currentState!.validate()) {
                          final tasting = await ClientTastingCreateRxObj
                              .clientTastingCreate(
                            customer_id: customer_id!,
                            Name: nameController.text.trim(),
                            Date: _dateController.text.trim(),
                            Time: _timeController.text.trim(),
                            Description: decsController.text.trim(),
                            ProductId: selectedProductList,
                          );
                          if (tasting) {
                            GetClientTastingListRXObj.getAllClientTastingList(
                                customer_id!);
                            NavigationService.goBack();
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(40.h)
            ],
          ),
        ),
      ),
    );
  }
}
