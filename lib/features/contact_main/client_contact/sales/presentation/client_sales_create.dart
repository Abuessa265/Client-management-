import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientSalesCreate extends StatefulWidget {
  const ClientSalesCreate({super.key});
  @override
  State<ClientSalesCreate> createState() => _ClientSalesCreateState();
}

class _ClientSalesCreateState extends State<ClientSalesCreate> {
  final _formKey = GlobalKey<FormState>();
  String? selectedName;
  final TextEditingController _priceController = TextEditingController();

  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _statusTypeController = TextEditingController();

  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        title: 'Client Create Sales',
        onCall: () {
          NavigationService.goBack;
        },
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 15.w,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIHelper.verticalSpace(24.h),
                Text('Price',
                    style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                UIHelper.verticalSpace(8.h),
                CustomTextFormFieldWidget(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter price';
                    }
                    return null;
                  },
                  controller: _priceController,
                  maxLines: 1,
                  fillColor: AppColor.cFAFAFA,
                  hintTxt: '\$1,200.00',
                ),
                UIHelper.verticalSpace(24.h),
                Text('Date', style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                UIHelper.verticalSpace(8.h),
                CustomTextFormFieldWidget(
                  readOnly: true,
                  maxLines: 1,
                  controller: _dateController,
                  fillColor: AppColor.cFAFAFA,
                  hintTxt: 'Select Date',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter date';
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
                CustomTextFormFieldWidget(
                  readOnly: true,
                  controller: _statusTypeController,
                  fillColor: AppColor.cFAFAFA,
                  hintTxt: 'Select status type',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a status type';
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
                            _statusTypeController.text = newValue ?? '';
                          });
                        },
                        items: ['pending', 'completed', 'cancelled']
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
                // Text('$customerId'),
                UIHelper.verticalSpace(120.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomCancelButton(
                        btnText: 'Cancel',
                        onCall: () => NavigationService.goBack(),
                      ),
                    ),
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

                            bool createSalesSuccess =
                                await ClientSalesCreateRxObj.clientSalesCreate(
                              Customer_id: customerId?.toString() ?? '',
                              Price: _priceController.text.trim(),
                              Date: _dateController.text.trim(),
                              status: _statusTypeController.text.trim(),
                            );

                            Navigator.of(context, rootNavigator: true).pop();

                            if (createSalesSuccess) {
                              GetClientSalesListRXObj.getAllClientSalesList(
                                  customerId!);
                              NavigationService.goBack();
                            } else {
                              ToastUtil.showShortToast(
                                  getRegisterRxObj.errorMessage ??
                                      'New sales created failed');
                            }
                          }
                        },
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(35.h)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
