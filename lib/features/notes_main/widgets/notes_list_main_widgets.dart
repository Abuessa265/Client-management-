// // ignore_for_file: unnecessary_null_comparison

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
// import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class NotesListMainWidgets extends StatelessWidget {
//   const NotesListMainWidgets({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return 
    
    
//     StreamBuilder(
//       stream: getGetGetNotesListMainRXRXObj.dataFetcher,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(
//             child: CircularProgressIndicator(
//               color: AppColor.c5F57FF,
//             ),
//           );
//         }

//         // Show error if there is one
//         if (snapshot.hasError) {
//           return Center(
//             child: Text('Error: ${snapshot.error}'),
//           );
//         }

//         // Check if data is null
//         if (!snapshot.hasData || snapshot.data == null) {
//           return Center(
//             child: Text('No data available'),
//           );
//         }
//         final notesMainList = snapshot.data!.data!.length;
//         if (notesMainList == null) {
//           return Center(
//             child: Text('No customer data available'),
//           );
//         }

//         return ListView.builder(
//           itemCount: notesMainList,
//           shrinkWrap: true,
//           primary: false,
//           itemBuilder: (context, index) {
//             var notesMainData = snapshot.data!.data![index];

//             if (notesMainData.type == 'notes') {
//               return GestureDetector(
//                 onTap: () async {
//                   await GetNoteTextDetailsMainRXObj.getNoteTextDetails(
//                       notesMainData.id.toString());
//                   NavigationService.navigateTo(
//                       Routes.notesTextDetailsScreenMain);
//                 },
//                 child: Padding(
//                   padding:
//                       EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
//                   child: Container(
//                     height: 56.h,
//                     decoration: BoxDecoration(color: AppColor.cFFFFFF),
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(vertical: 9.h, horizontal: 12.w),
//                       child: Row(
//                         children: [
//                           Container(
//                             height: 24.h,
//                             width: 22.w,
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(4.r),
//                                 color: AppColor.c5F57FF),
//                             child: Padding(
//                               padding: const EdgeInsets.all(3.0),
//                               child: SvgPicture.asset(
//                                 AppIcons.task,
//                                 color: AppColor.cFFFFFF,
//                               ),
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(18.w),
//                           Flexible(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   notesMainData.name ?? "No name",
//                                   style: TextFontStyle.textStyle14PoppinsW400,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 Text(
//                                   DateTimeUtils.toUiDate(
//                                       notesMainData.date?.toString() ?? ""),
//                                   style: TextFontStyle.textStyle10PoppinsW400
//                                       .copyWith(color: AppColor.c838484),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             } else {
//               return GestureDetector(
//                 onTap: () async {
//                   await GetVoiceDetailsMainRXObj.getVoiceDetailsMain(
//                       notesMainData.id.toString());
//                   NavigationService.navigateTo(
//                       Routes.notesVoiceDetailsScreenMain);
//                 },
//                 child: Padding(
//                   padding:
//                       EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
//                   child: Container(
//                     height: 56.h,
//                     decoration: BoxDecoration(color: AppColor.cFFFFFF),
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(vertical: 9.h, horizontal: 12.w),
//                       child: Row(
//                         children: [
//                           Container(
//                             height: 24.h,
//                             width: 22.w,
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(4.r),
//                                 color: AppColor.c5F57FF),
//                             child: Padding(
//                               padding: const EdgeInsets.all(3.0),
//                               child: SvgPicture.asset(
//                                 AppIcons.voice,
//                                 color: AppColor.cFFFFFF,
//                               ),
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(18.w),
//                           Flexible(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   notesMainData.title ?? "No title",
//                                   style: TextFontStyle.textStyle14PoppinsW400,
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 Text(
//                                   DateTimeUtils.toUiDate(
//                                       notesMainData.date?.toString() ?? ""),
//                                   style: TextFontStyle.textStyle10PoppinsW400
//                                       .copyWith(color: AppColor.c838484),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }
//           },
//         );
//       },
//     );
  
//   }
// }
