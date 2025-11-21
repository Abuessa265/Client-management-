// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
// import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
// import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/toast.dart';

// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class ProspectMeetingCreateWidgets extends StatefulWidget {
//   const ProspectMeetingCreateWidgets({super.key});
//   @override
//   State<ProspectMeetingCreateWidgets> createState() =>
//       _ProspectMeetingCreateWidgetsState();
// }

// class _ProspectMeetingCreateWidgetsState
//     extends State<ProspectMeetingCreateWidgets> {
//   final _formKey = GlobalKey<FormState>();
//   int? selectedReminder;
//   String? selectedName;
//   String? selectedId;

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _meetingDescController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _dateController = TextEditingController();
//   final TextEditingController _timeController = TextEditingController();
//   final TextEditingController _remaindTimeController = TextEditingController();

//   DateTime selectedDate = DateTime.now();
//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null && picked != selectedDate) {
//       setState(() {
//         selectedDate = picked;
//         _dateController.text = "${selectedDate.toLocal()}".split(' ')[0];
//       });
//     }
//   }

//   TimeOfDay selectedTime = TimeOfDay.now();
//   Future<void> _selectTime(BuildContext context) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: selectedTime,
//     );
//     if (picked != null && picked != selectedTime) {
//       setState(() {
//         selectedTime = picked;
//         final formattedTime =
//             '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00';
//         _timeController.text = formattedTime;
//       });
//     }
//   }

//   bool _value = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cFFFFFF,
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
//         child: StreamBuilder(
//           stream: CustomerListHomeProspectRXObj.dataFetcher,
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(child: CircularProgressIndicator());
//             }
//             if (!snapshot.hasData || snapshot.data?.data == null) {
//               return Center(child: Text("No contacts found"));
//             }
//             final contactData = snapshot.data!.data!;

//             return Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Meeting With',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     readOnly: true,
//                     controller: _nameController,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Meeting with',
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please select meeting with';
//                       }
//                       return null;
//                     },
//                     suffixIcon: Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 12.w),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton<String>(
//                           dropdownColor: Colors.white,
//                           icon: SvgPicture.asset(AppImages.arry),
//                           onChanged: (String? newValue) {
//                             setState(() {
//                               selectedName = newValue;
//                               _nameController.text = newValue ?? '';
//                               final selectedCustomer = contactData.firstWhere(
//                                 (customer) => customer.companyName == newValue,
//                               );

//                               selectedId = selectedCustomer.id?.toString();

//                               print("Selected Company: $selectedName");
//                               print("Selected ID: $selectedId");
//                             });
//                           },
//                           items: contactData
//                               .map<DropdownMenuItem<String>>((customer) {
//                             return DropdownMenuItem<String>(
//                               value: customer.companyName ?? '',
//                               child: Text(
//                                 customer.companyName ?? '',
//                                 overflow: TextOverflow.ellipsis,
//                                 maxLines: 1,
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//                   Text('Meeting Description',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     controller: _meetingDescController,
//                     maxLines: 1,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Meeting Description',
//                     validator: (value) => value == null || value.isEmpty
//                         ? 'Enter meeting description'
//                         : null,
//                   ),
//                   UIHelper.verticalSpace(24.h),
//                   Text('Location',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     controller: _locationController,
//                     maxLines: 1,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Location',
//                     validator: (value) => value == null || value.isEmpty
//                         ? 'Enter location'
//                         : null,
//                   ),
//                   UIHelper.verticalSpace(24.h),
//                   Text('Date',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     readOnly: true,
//                     maxLines: 1,
//                     controller: _dateController,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Select Date',
//                     validator: (value) =>
//                         value == null || value.isEmpty ? 'Enter date' : null,
//                     suffixIcon: Transform.scale(
//                       scale: 0.60,
//                       child: GestureDetector(
//                         onTap: () => _selectDate(context),
//                         child: Image.asset(AppImages.clender, height: 20.h),
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//                   Text('Time',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     maxLines: 1,
//                     readOnly: true,
//                     controller: _timeController,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Select Time',
//                     validator: (value) =>
//                         value == null || value.isEmpty ? 'Enter time' : null,
//                     suffixIcon: GestureDetector(
//                       onTap: () => _selectTime(context),
//                       child: Transform.scale(
//                         scale: 1.2,
//                         child: Icon(Icons.access_time_sharp),
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//                   Container(
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(4.r),
//                         border: Border.all(color: AppColor.cE3E3E3)),
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(
//                           vertical: 10.h, horizontal: 12.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text('Set Reminder',
//                               style: TextFontStyle.headline18c3F3B3Bpoppinsw500
//                                   .copyWith(fontSize: 16.sp)),
//                           Transform.scale(
//                             scale: 0.90,
//                             child: CupertinoSwitch(
//                               activeTrackColor: AppColor.c4CAF50,
//                               inactiveThumbColor: AppColor.cE8F5E9,
//                               thumbColor: AppColor.cFFFFFF,
//                               inactiveTrackColor: Colors.black87,
//                               value: _value,
//                               onChanged: (value) {
//                                 setState(() {
//                                   _value = value;
//                                 });
//                               },
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(12.h),
//                   Text('Remind Me Before',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(12.h),
//                   CustomTextFormFieldWidget(
//                     controller: _remaindTimeController,
//                     maxLines: 1,
//                     readOnly: true,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Remind Me Before',
//                     suffixIcon: Transform.scale(
//                       scale: 0.60,
//                       child: GestureDetector(
//                         onTap: () {
//                           showModalBottomSheet(
//                             context: context,
//                             builder: (context) {
//                               final reminderOptions = [5, 10, 30, 60];
//                               return Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: reminderOptions.map((option) {
//                                   return ListTile(
//                                     title: Text('$option Minutes'),
//                                     onTap: () {
//                                       setState(() {
//                                         selectedReminder = option;
//                                         _remaindTimeController.text =
//                                             '$option Minutes';
//                                       });
//                                       Navigator.pop(context);
//                                     },
//                                   );
//                                 }).toList(),
//                               );
//                             },
//                           );
//                         },
//                         child: SvgPicture.asset(AppImages.arry),
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(34.h),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: CustomCancelButton(
//                           btnText: 'Cancel',
//                         ),
//                       ),
//                       UIHelper.horizontalSpace(10.w),
//                       Expanded(
//                         child: CustomSaveButton(
//                           btnText: 'Save',
//                           onCall: () async {
//                             if (_formKey.currentState!.validate()) {
//                               showDialog(
//                                 context: context,
//                                 barrierDismissible: false,
//                                 builder: (context) =>
//                                     loadingIndicatorCircle(context: context),
//                               );

//                               bool createMeetingSuccess =
//                                   await MeetingCreateHomeRxObj
//                                       .meetingCreateHome(
//                                 customer_id: selectedId?.toString() ?? '',
//                                 name: _nameController.text.trim(),
//                                 description: _meetingDescController.text.trim(),
//                                 location: _locationController.text.trim(),
//                                 date: _dateController.text.trim(),
//                                 time: _timeController.text.trim(),
//                                 reminder: _value,
//                                 reminder_time: selectedReminder ?? 0,
//                               );

//                               Navigator.of(context, rootNavigator: true).pop();

//                               if (createMeetingSuccess) {
//                                 NavigationService.goBack();
//                               } else {
//                                 ToastUtil.showShortToast(
//                                     getRegisterRxObj.errorMessage ??
//                                         'New meeting created failed');
//                               }
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
