// // ignore_for_file: unnecessary_null_comparison

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:intl/intl.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
// import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class TastingMainListWidgets extends StatefulWidget {
//   const TastingMainListWidgets({super.key});

//   @override
//   State<TastingMainListWidgets> createState() => _TastingMainListWidgetsState();
// }

// class _TastingMainListWidgetsState extends State<TastingMainListWidgets> {
//   // final customerId = getGetCustomerContactDetailsListRXObj
//   //     .dataFetcher.value.data!.customer!.id;
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: GetProspectTastingListRXObj.dataFetcher,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(
//             child: CircularProgressIndicator(
//               color: AppColor.c5F57FF,
//             ),
//           );
//         }
//         if (snapshot.hasError) {
//           return Center(
//             child: Text('Error: ${snapshot.error}'),
//           );
//         }
//         if (!snapshot.hasData || snapshot.data == null) {
//           return Center(
//             child: Text('No data available'),
//           );
//         }
//         final tastingList = snapshot.data!.data!.tasting!.length;
//         if (tastingList == null) {
//           return Center(
//             child: Text('No customer data available'),
//           );
//         }

//         return ListView.builder(
//           itemCount: tastingList,
//           itemBuilder: (context, index) {
//             var tastingData = snapshot.data!.data!.tasting![index];

//             return GestureDetector(
//               onTap: () async {
//                 // await GetProspectTastingDetailsRXObj.getAllTastingDetails(
//                 //     tastingData.id, customerId!);
//                 // await NavigationService.navigateTo(Routes.tastingDetailsScreen);
//               },
//               child: Padding(
//                 padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
//                 child: Container(
//                   height: 56.h,
//                   decoration: BoxDecoration(color: AppColor.cFFFFFF),
//                   child: Padding(
//                     padding:
//                         EdgeInsets.symmetric(vertical: 9.h, horizontal: 12.w),
//                     child: Row(
//                       children: [
//                         Container(
//                           height: 24.h,
//                           width: 22.w,
//                           decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(4.r),
//                               color: AppColor.c5F57FF),
//                           child: Padding(
//                             padding: const EdgeInsets.all(3.0),
//                             child: SvgPicture.asset(
//                               AppIcons.tasting,
//                               color: AppColor.cFFFFFF,
//                             ),
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(18.w),
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               tastingData.name ?? "No name",
//                               style: TextFontStyle.textStyle14PoppinsW400,
//                             ),
//                             Text(
//                               _formatDate(tastingData.date!.toString()),
//                               style: TextFontStyle.textStyle10PoppinsW400
//                                   .copyWith(color: AppColor.c838484),
//                             ),
//                           ],
//                         ),
//                         Spacer(),
//                         Text(_formatTime(tastingData.time!)),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   String _formatDate(String? rawDate) {
//     if (rawDate == null || rawDate.isEmpty) return 'N/A';
//     try {
//       DateTime parsedDate = DateTime.parse(rawDate);
//       return DateFormat('MMM d, yyyy').format(parsedDate);
//     } catch (e) {
//       return rawDate;
//     }
//   }

//   String _formatTime(String? rawTime) {
//     if (rawTime == null || rawTime.isEmpty) return 'N/A';
//     try {
//       final parsedTime = DateFormat('HH:mm:ss').parse(rawTime);
//       return DateFormat('h:mm a').format(parsedTime); // 8:30 PM
//     } catch (e) {
//       return rawTime;
//     }
//   }
// }
