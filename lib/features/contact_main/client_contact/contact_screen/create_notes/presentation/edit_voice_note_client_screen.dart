// ignore_for_file: unused_element, use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class EditVoiceNoteClientScreen extends StatefulWidget {
  final String voiceId;
  final String voiceTitle;
  final String voiceDate;
  final String voiceDesc;

  const EditVoiceNoteClientScreen(
      {super.key,
      required this.voiceId,
      required this.voiceTitle,
      required this.voiceDate,
      required this.voiceDesc});

  @override
  State<EditVoiceNoteClientScreen> createState() =>
      _EditVoiceNoteClientScreenState();
}

class _EditVoiceNoteClientScreenState extends State<EditVoiceNoteClientScreen> {
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _voiceTttle = TextEditingController();
  final TextEditingController _voiceDetails = TextEditingController();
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
  void initState() {
    super.initState();
    _voiceTttle.text = widget.voiceTitle;
    _dateController.text = DateTimeUtils.toUiDate(widget.voiceDate);
    _voiceDetails.text = widget.voiceDesc;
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
            onTap: () => Get.back(),
            child: Transform.scale(
              scale: 2,
              child: SvgPicture.asset(AppImages.backbutton),
            ),
          ),
        ),
        title: Text(
          'Edit Voice Note',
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
              UIHelper.verticalSpace(24.h),
              Text('Title', style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _voiceTttle,
                maxLines: 1,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Title',
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter a title'
                    : null,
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
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter date' : null,
                suffixIcon: Transform.scale(
                  scale: 0.60,
                  child: GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Image.asset(AppImages.clender, height: 20.h),
                  ),
                ),
              ),
              UIHelper.verticalSpace(24.h),
              Text('Note Details',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _voiceDetails,
                maxLines: 2,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Description',
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter details'
                    : null,
              ),
              UIHelper.verticalSpace(40.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: CustomCancelButton(
                    btnText: 'Cancel',
                    onCall: () {
                      NavigationService.goBack();
                    },
                  )),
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
                          await VoiceNoteEditClientRxObj.voiceNoteEditClient(
                            voiceId: widget.voiceId,
                            customer_id: customerId.toString(),
                            title: _voiceTttle.text.trim(),
                            description: _voiceDetails.text.trim(),
                            date: _dateController.text.trim(),
                          );
                          Navigator.of(context, rootNavigator: true).pop();

                          await GetClientNotesListListRXObj.getClientNotesList(
                              customerId!);

                          await GetVoiceDetailsClientRXObj
                              .getVoiceDetailsClient(widget.voiceId.toString(),
                                  customerId!.toString());
                          await NavigationService.goBack();
                        } else {
                          Get.snackbar("Error", "Not save data");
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
