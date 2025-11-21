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

// class ProspectTaskCreateWidgets extends StatefulWidget {
//   const ProspectTaskCreateWidgets({super.key});
//   @override
//   State<ProspectTaskCreateWidgets> createState() =>
//       _ProspectTaskCreateWidgetsState();
// }

// class _ProspectTaskCreateWidgetsState extends State<ProspectTaskCreateWidgets> {
//   final _formKey = GlobalKey<FormState>();
//   int? selectedReminder;
//   String? selectedName;
//   String? selectedId;

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _meetingDescController = TextEditingController();
//   final TextEditingController _dateController = TextEditingController();
//   final TextEditingController _timeController = TextEditingController();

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
//                   Text('Task With',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     readOnly: true,
//                     controller: _nameController,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Task with',
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please select task with';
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
//                   // CustomTextFormField for Time selection
//                   CustomTextFormFieldWidget(
//                     maxLines: 1,
//                     readOnly: true,
//                     controller: _timeController,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Select Time',
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Enter time';
//                       }
//                       return null;
//                     },
//                     suffixIcon: Padding(
//                       padding: const EdgeInsets.symmetric(),
//                       child: GestureDetector(
//                         onTap: () => _selectTime(context),
//                         child: Transform.scale(
//                             scale: 1.2, child: Icon(Icons.access_time_sharp)),
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//                   Text('Task Description',
//                       style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
//                   UIHelper.verticalSpace(8.h),
//                   CustomTextFormFieldWidget(
//                     controller: _meetingDescController,
//                     maxLines: 3,
//                     fillColor: AppColor.cFAFAFA,
//                     hintTxt: 'Meeting Description',
//                     validator: (value) => value == null || value.isEmpty
//                         ? 'Enter meeting description'
//                         : null,
//                   ),
//                   UIHelper.verticalSpace(24.h),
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

//                               bool createTaskSuccess =
//                                   await TaskCreateHomeRxObj.taskCreateHome(
//                                 customer_id: selectedId?.toString() ?? '',
//                                 name: _nameController.text.trim(),
//                                 description: _meetingDescController.text.trim(),
//                                 date: _dateController.text.trim(),
//                                 time: _timeController.text.trim(),
//                               );

//                               Navigator.of(context, rootNavigator: true).pop();

//                               if (createTaskSuccess) {
//                                 NavigationService.goBack();
//                               } else {
//                                 ToastUtil.showShortToast(
//                                     getRegisterRxObj.errorMessage ??
//                                         'New task created failed');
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
