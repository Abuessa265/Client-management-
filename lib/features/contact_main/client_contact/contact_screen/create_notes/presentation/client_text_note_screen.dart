// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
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

class ClientTextNoteScreen extends StatefulWidget {
  const ClientTextNoteScreen({super.key});
  @override
  State<ClientTextNoteScreen> createState() => _ClientTextNoteScreenState();
}

class _ClientTextNoteScreenState extends State<ClientTextNoteScreen> {
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;
  final _formKey = GlobalKey<FormState>();
  String? selectedName;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _taskDescController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        title: 'Text Note'.tr,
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
                Text('Title'.tr,
                    style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                UIHelper.verticalSpace(8.h),
                CustomTextFormFieldWidget(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter task Name'.tr;
                    }
                    return null;
                  },
                  controller: _nameController,
                  maxLines: 1,
                  fillColor: AppColor.cFAFAFA,
                  hintTxt: 'Title'.tr,
                ),
                UIHelper.verticalSpace(24.h),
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
                Text('Note Details'.tr,
                    style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                UIHelper.verticalSpace(8.h),
                CustomTextFormFieldWidget(
                  controller: _taskDescController,
                  maxLines: 3,
                  fillColor: AppColor.cFAFAFA,
                  hintTxt: 'Note Description'.tr,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter note description'.tr;
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(180.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomCancelButton(
                        btnText: 'Cancel'.tr,
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: CustomSaveButton(
                        btnText: 'Save'.tr,
                        //onCall: _submitTsakForm,
                        onCall: () async {
                          if (_formKey.currentState!.validate()) {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) =>
                                  loadingIndicatorCircle(context: context),
                            );

                            bool createTextNoteSuccess =
                                await ClientTextNoteCreateRxObj
                                    .clientTextNoteCreate(
                              customer_id: customerId?.toString() ?? '',
                              name: _nameController.text.trim(),
                              description: _taskDescController.text.trim(),
                              date: _dateController.text.trim(),
                            );

                            Navigator.of(context, rootNavigator: true).pop();
                            GetClientNotesListListRXObj.getClientNotesList(
                                customerId!);

                            if (createTextNoteSuccess) {
                              NavigationService.goBack();
                            } else {
                              ToastUtil.showShortToast(
                                  getRegisterRxObj.errorMessage ??
                                      'New text note created failed'.tr);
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
      ),
    );
  }
}
