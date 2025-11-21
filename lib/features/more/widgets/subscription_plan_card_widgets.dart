// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';

// class SubscriptionPlanCardWidgets extends StatelessWidget {
//   final String fees;
//   const SubscriptionPlanCardWidgets({super.key, required this.fees});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12.r),
//         color: Colors.white,
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Left side (Price section)
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Free',
//                 style: TextFontStyle.textStyle14nunitoSansW400,
//               ),
//               SizedBox(height: 4.h),
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     fees,
//                     style: TextStyle(
//                       fontSize: 24.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(width: 4.w),
//                   Text(
//                     '/ Month',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 6.h),
//               Text(
//                 'Perfect for starters',
//                 style: TextStyle(
//                   fontSize: 12.sp,
//                   color: AppColor.c5F57FF,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(width: 20.w),

//           // Right side (Features)
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'You Get',
//                   style: TextFontStyle.textStyle14nunitoSansW400,
//                 ),
//                 SizedBox(height: 6.h),
//                 _featureItem('Tens of thousands of episodes and movies'),
//                 _featureItem('Download to watch later'),
//                 _featureItem('No ads, just fun'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _featureItem(String text) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 4.h),
//       child: Row(
//         children: [
//           Icon(Icons.check, color: AppColor.c5F57FF, size: 16.sp),
//           SizedBox(width: 6.w),
//           Expanded(
//             child: Text(
//               text,
//               style: TextStyle(fontSize: 12.sp),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
