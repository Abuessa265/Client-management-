// ignore_for_file: non_constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_searchfield_widget.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class EditTastingStatusScreen extends StatefulWidget {
  final dynamic tastingData;
  final List<dynamic> productList;

  const EditTastingStatusScreen({
    super.key,
    required this.tastingData,
    required this.productList,
  });

  @override
  State<EditTastingStatusScreen> createState() =>
      _EditTastingStatusScreenState();
}

class _EditTastingStatusScreenState extends State<EditTastingStatusScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController decsController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  List<dynamic> selectedProductList = [];
  final customer_id = getGetCustomerContactDetailsListRXObj
      .dataFetcher.value.data!.customer!.id;
  String searchQuery = '';

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  void initState() {
    super.initState();

    // prefill data from tastingData
    nameController.text = widget.tastingData.name ?? '';
    decsController.text = widget.tastingData.description ?? '';
    _dateController.text =
        DateTimeUtils.toUiDate(widget.tastingData.date.toString());
    _timeController.text =
        DateTimeUtils.toUiTime(widget.tastingData.time ?? '');

    // preselect products
    selectedProductList =
        widget.productList.map((p) => p.id).toList(); // store ids
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        _dateController.text = "${selectedDate.toLocal()}".split(' ')[0];
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked =
        await showTimePicker(context: context, initialTime: selectedTime);
    if (picked != null) {
      setState(() {
        selectedTime = picked;
        final formattedTime =
            '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00';
        _timeController.text = formattedTime;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        onCall: () {
          Navigator.pop(context);
        },
        title: 'Edit Tasting'.tr,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(20.h),
              Text('Name'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: nameController,
                maxLines: 1,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Enter your tasting name'.tr,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter name'.tr : null,
              ),
              UIHelper.verticalSpace(20.h),

              /// Date
              Text('Date'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _dateController,
                readOnly: true,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select Date'.tr,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter date' : null,
                suffixIcon: GestureDetector(
                  onTap: () => _selectDate(context),
                  child: Image.asset(AppImages.clender, height: 20.h),
                ),
              ),
              UIHelper.verticalSpace(20.h),

              /// Time
              Text('Time'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _timeController,
                readOnly: true,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select Time'.tr,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter time'.tr : null,
                suffixIcon: GestureDetector(
                  onTap: () => _selectTime(context),
                  child: const Icon(Icons.access_time_sharp),
                ),
              ),
              UIHelper.verticalSpace(20.h),

              /// Description
              Text('Tasting Description'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: decsController,
                maxLines: 3,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Tasting Description'.tr,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter description' : null,
              ),
              UIHelper.verticalSpace(24.h),

              /// Product list
              Text('Select Product'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(11.h),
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
                padding: EdgeInsets.all(11.w),
                decoration: BoxDecoration(color: AppColor.cFAFAFA),
                child: SizedBox(
                  height: 220.h,
                  child: StreamBuilder(
                    stream: getProductRxObj.allProductListStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      final products = snapshot.data?.data?.data ?? [];

                      final filterdProducts = products.where((product) {
                        final name = product.wineName?.toLowerCase() ?? "";
                        return name.contains(searchQuery);
                      }).toList();

                      if (filterdProducts.isEmpty) {
                        return Center(child: Text('No product found.'.tr));
                      }
                      return ListView.separated(
                        itemCount: filterdProducts.length,
                        itemBuilder: (context, index) {
                          final productData = filterdProducts[index];
                          final isSelected =
                              selectedProductList.contains(productData.id);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedProductList.remove(productData.id);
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
                                    Text(productData.wineName ?? '',
                                        style: TextFontStyle
                                            .textStyle14PoppinsW400),
                                    Icon(
                                        CupertinoIcons.check_mark_circled_solid,
                                        color: isSelected
                                            ? Colors.green
                                            : Colors.grey.shade300),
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
              ),
              UIHelper.verticalSpace(24.h),

              /// Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomCancelButton(
                      btnText: 'Cancel'.tr,
                      onCall: () => NavigationService.goBack(),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: CustomSaveButton(
                      btnText: 'Save'.tr,
                      onCall: () async {
                        if (_formKey.currentState!.validate()) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                                loadingIndicatorCircle(context: context),
                          );
                          bool result = await ProspectTastingEditRxObj
                              .prospectTastingEdit(
                            tastingId: widget.tastingData.id.toString(),
                            customer_id: customer_id!.toString(),
                            Name: nameController.text.trim(),
                            Date: DateTimeUtils.toApiDate(
                                _dateController.text.trim()),
                            Time: DateTimeUtils.toApiTime(
                                _timeController.text.trim()),
                            Description: decsController.text.trim(),
                            ProductId: selectedProductList,
                          );
                          Navigator.of(context, rootNavigator: true).pop();
                          if (result) {
                            await GetProspectTastingListRXObj.getAllTastingList(
                                customer_id!);
                            await GetProspectTastingDetailsRXObj
                                .getAllTastingDetails(
                                    widget.tastingData.id, customer_id!);
                            await NavigationService.goBack();
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
