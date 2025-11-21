// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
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

class EditTaskClientScreen extends StatefulWidget {
  final int taskId;
  final String taskName;
  final String taskDescription;
  final String taskDate;
  final String taskTime;

  const EditTaskClientScreen(
      {super.key,
      required this.taskId,
      required this.taskName,
      required this.taskDescription,
      required this.taskDate,
      required this.taskTime});
  @override
  State<EditTaskClientScreen> createState() => _EditTaskClientScreenState();
}

class _EditTaskClientScreenState extends State<EditTaskClientScreen> {
  final _formKey = GlobalKey<FormState>();
  String? selectedName;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _taskDescController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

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
    _nameController.text = widget.taskName;
    _taskDescController.text = widget.taskDescription;
    _dateController.text = DateTimeUtils.toUiDate(widget.taskDate);
    _timeController.text = DateTimeUtils.toUiTime(widget.taskTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        title: 'Create Task'.tr,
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
                Text('Task name'.tr,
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
                  hintTxt: 'Knight Tiger'.tr,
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
                Text('Time'.tr,
                    style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                UIHelper.verticalSpace(8.h),
                // CustomTextFormField for Time selection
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
                UIHelper.verticalSpace(24.h),
                Text('Task Description'.tr,
                    style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
                UIHelper.verticalSpace(8.h),
                CustomTextFormFieldWidget(
                  controller: _taskDescController,
                  maxLines: 3,
                  fillColor: AppColor.cFAFAFA,
                  hintTxt: 'Task Description'.tr,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter task description'.tr;
                    }
                    return null;
                  },
                ),

                // Text('$customerId'),
                UIHelper.verticalSpace(120.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomCancelButton(
                        btnText: 'Cancel'.tr,
                        onCall: () {
                          NavigationService.goBack();
                        },
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: CustomSaveButton(
                        btnText: 'Save'.tr,
                        // onCall: _submitTsakForm,
                        onCall: () async {
                          if (_formKey.currentState!.validate()) {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) =>
                                  loadingIndicatorCircle(context: context),
                            );
                            bool editTaskSuccess =
                                await TaskEditClientRxObj.taskEditClient(
                              taskId: widget.taskId.toString(),
                              customer_id: customerId?.toString() ?? '',
                              name: _nameController.text.trim(),
                              description: _taskDescController.text.trim(),
                              date: DateTimeUtils.toApiDate(
                                  _dateController.text.trim()),
                              time: DateTimeUtils.toApiTime(
                                  _timeController.text.trim()),
                            );

                            Navigator.of(context, rootNavigator: true).pop();
                            await GetClientTaskListRXObj.getClientAllTaskList(
                                customerId!);

                            if (editTaskSuccess) {
                              await GetTaskDetailsClientRXObj
                                  .getAllTaskDetailsClient(
                                      widget.taskId.toString(),
                                      customerId!.toString());
                              NavigationService.goBack();
                            } else {
                              ToastUtil.showShortToast(
                                  getRegisterRxObj.errorMessage ??
                                      'Edit task  failed'.tr);
                            }
                          }
                        },
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(5.h)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
