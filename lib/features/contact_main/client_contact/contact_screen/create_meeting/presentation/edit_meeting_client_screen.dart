// ignore_for_file: use_build_context_synchronously

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class EditMeetingClientScreen extends StatefulWidget {
  final int meetingId;
  final String name;
  final String date;
  final String time;
  final String desc;
  final String location;
  final int remainder;
  const EditMeetingClientScreen(
      {super.key,
      required this.meetingId,
      required this.name,
      required this.date,
      required this.time,
      required this.desc,
      required this.location,
      required this.remainder});
  @override
  State<EditMeetingClientScreen> createState() =>
      _EditMeetingClientScreenState();
}

class _EditMeetingClientScreenState extends State<EditMeetingClientScreen> {
  final _formKey = GlobalKey<FormState>();
  int? selectedReminder;
  String? selectedName;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _meetingDescController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _remaindTimeController = TextEditingController();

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

  bool _value = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.name;
    _meetingDescController.text = widget.desc;
    _locationController.text = widget.location;
    _dateController.text = DateTimeUtils.toUiDate(widget.date);
    _timeController.text = DateTimeUtils.toUiTime(widget.time);
    _remaindTimeController.text = widget.remainder.toString();
    _value = widget.remainder > 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        title: 'Edit Meeting'.tr,
        onCall: () {
          NavigationService.goBack;
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: StreamBuilder(
          stream: GetCustomerContactClientDetailsRXObj.dataFetcher,
          builder: (context, snapshot) {
            final contactDataId = snapshot.data?.data?.customer?.id;
            return Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Meeting Name'.tr,
                      style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormFieldWidget(
                    controller: _nameController,
                    maxLines: 1,
                    fillColor: AppColor.cFAFAFA,
                    hintTxt: 'Meeting Name'.tr,
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter meeting name'.tr
                        : null,
                  ),
                  UIHelper.verticalSpace(24.h),
                  Text('Meeting Description'.tr,
                      style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormFieldWidget(
                    controller: _meetingDescController,
                    maxLines: 1,
                    fillColor: AppColor.cFAFAFA,
                    hintTxt: 'Meeting Description'.tr,
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter meeting description'.tr
                        : null,
                  ),
                  UIHelper.verticalSpace(24.h),
                  Text('Location'.tr,
                      style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormFieldWidget(
                    controller: _locationController,
                    maxLines: 1,
                    fillColor: AppColor.cFAFAFA,
                    hintTxt: 'Location'.tr,
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter location'.tr
                        : null,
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
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Enter date'.tr : null,
                    suffixIcon: Transform.scale(
                      scale: 0.60,
                      child: GestureDetector(
                        onTap: () => _selectDate(context),
                        child: Image.asset(AppImages.clender, height: 20.h),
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
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Enter time'.tr : null,
                    suffixIcon: GestureDetector(
                      onTap: () => _selectTime(context),
                      child: Transform.scale(
                        scale: 1.2,
                        child: Icon(Icons.access_time_sharp),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        border: Border.all(color: AppColor.cE3E3E3)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 10.h, horizontal: 12.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Set Reminder'.tr,
                              style: TextFontStyle.headline18c3F3B3Bpoppinsw500
                                  .copyWith(fontSize: 16.sp)),
                          Transform.scale(
                            scale: 0.90,
                            child: CupertinoSwitch(
                              activeTrackColor: AppColor.c4CAF50,
                              inactiveThumbColor: AppColor.cE8F5E9,
                              thumbColor: AppColor.cFFFFFF,
                              inactiveTrackColor: Colors.black87,
                              value: _value,
                              onChanged: (value) {
                                setState(() {
                                  _value = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(12.h),
                  Text('Remind Me Before'.tr,
                      style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                  UIHelper.verticalSpace(12.h),
                  CustomTextFormFieldWidget(
                    controller: _remaindTimeController,
                    maxLines: 1,
                    readOnly: true,
                    fillColor: AppColor.cFAFAFA,
                    hintTxt: 'Remind Me Before'.tr,
                    suffixIcon: Transform.scale(
                      scale: 0.60,
                      child: GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              final reminderOptions = [1, 2, 3, 7];
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: reminderOptions.map((option) {
                                  return ListTile(
                                    title: Text('$option days'),
                                    onTap: () {
                                      setState(() {
                                        selectedReminder = option;
                                        _remaindTimeController.text =
                                            '$option days';
                                      });
                                      Navigator.pop(context);
                                    },
                                  );
                                }).toList(),
                              );
                            },
                          );
                        },
                        child: SvgPicture.asset(AppImages.arry),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(34.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomCancelButton(
                            btnText: 'Cancel'.tr,
                            onCall: () => NavigationService.goBack()),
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

                              bool editMeetingClient =
                                  await MeetingEditClientRxObj
                                      .meetingEditClient(
                                meetingId: widget.meetingId.toString(),
                                customer_id: contactDataId?.toString() ?? '',
                                name: _nameController.text.trim(),
                                description: _meetingDescController.text.trim(),
                                location: _locationController.text.trim(),
                                date: DateTimeUtils.toApiDate(
                                    _dateController.text.trim()),
                                time: DateTimeUtils.toApiTime(
                                    _timeController.text.trim()),
                                reminder: _value,
                                reminder_time: selectedReminder ??
                                    int.tryParse(_remaindTimeController.text
                                        .split(' ')
                                        .first) ??
                                    0,
                              );

                              Navigator.of(context, rootNavigator: true).pop();
                              await GetClientMeetingListRXObj
                                  .getAllClientMeetingList(contactDataId!);

                              if (editMeetingClient) {
                                GetMeetingDetailsClientRXObj
                                    .getAllMeetingDetailsClient(
                                        widget.meetingId.toString(),
                                        contactDataId.toString());
                                NavigationService.goBack();
                              } else {
                                ToastUtil.showShortToast(
                                    getRegisterRxObj.errorMessage ??
                                        'Edit meeting failed'.tr);
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
