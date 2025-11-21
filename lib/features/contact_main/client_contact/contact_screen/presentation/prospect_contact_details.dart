// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/toast.dart';

// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class ProspectContactDetails extends StatefulWidget {
//   final String name;
//   final String phone;

//   const ProspectContactDetails({
//     super.key,
//     required this.name,
//     required this.phone,
//   });
//   @override
//   State<ProspectContactDetails> createState() => _ProspectContactDetailsState();
// }

// class _ProspectContactDetailsState extends State<ProspectContactDetails> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.c5F57FF,
//       appBar: CustomAppBar(
//         onCall: () {
//           NavigationService.goBack;
//         },
//         title: 'Contact Details',
//       ),
//       body: SizedBox.expand(
//         child: Container(
//           decoration: BoxDecoration(
//             color: AppColor.cFFFFFF,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(40.r),
//               topRight: Radius.circular(40.r),
//             ),
//           ),
//           child: Padding(
//             padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text(
//                       'Name : ',
//                       style: TextFontStyle.textStyle16PoppinsW500
//                           .copyWith(fontWeight: FontWeight.w900),
//                     ),
//                     Text(
//                       widget.name,
//                       style: TextFontStyle.textStyle16PoppinsW500
//                           .copyWith(fontSize: 14.sp),
//                     ),
//                   ],
//                 ),
//                 UIHelper.verticalSpace(24.h),
//                 Row(
//                   children: [
//                     Text(
//                       'Phone : ',
//                       style: TextFontStyle.textStyle16PoppinsW500
//                           .copyWith(fontWeight: FontWeight.w900),
//                     ),
//                     Text(
//                       widget.phone,
//                       style: TextFontStyle.textStyle16PoppinsW500
//                           .copyWith(fontSize: 14.sp),
//                     ),
//                   ],
//                 ),
//                 UIHelper.verticalSpace(34.h),
//                 CustomSaveButton(
//                   btnText: 'Save',
//                   onCall: () async {
//                     bool result = await ImportContactRxObj.importContact(
//                         owner_name: widget.name, phone: widget.phone);

//                     if (result) {
//                       ToastUtil.showShortToast('Import form Contacts Imported');
//                       NavigationService.goBack;
//                     } else {
//                       ToastUtil.showShortToast('Contact not Import');
//                     }
//                   },
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
