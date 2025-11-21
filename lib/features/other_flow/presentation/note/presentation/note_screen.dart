// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_appbar_one.dart';

// class NotesScreen extends StatefulWidget {
//   const NotesScreen({super.key});

//   @override
//   State<NotesScreen> createState() => _NotesScreenState();
// }

// class _NotesScreenState extends State<NotesScreen> {
//   final TextEditingController _searchController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cF9FAFF,
//       body: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           SizedBox(
//             height: 180.h,
//             child: CustomAppbarOne(
//               title: 'Notes',
//               onCall: () {
//               },
//             ),
//           ),
//           Positioned(
//             top: 160.h,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
//               decoration: BoxDecoration(
//                 color: AppColor.cFFFFFF,
//                 borderRadius: BorderRadius.vertical(
//                   top: Radius.circular(30.r),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   TextFormField(
//                     controller: _searchController,
//                     decoration: InputDecoration(
//                       hintText: 'Search',
//                       contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12.r),
//                         borderSide: BorderSide(color: AppColor.c848585),
//                       ),
//                     ),
//                   )          ,
//                   SizedBox(height: 50,),
//                   TextFormField(
//                     controller: _searchController,
//                     decoration: InputDecoration(
//                       hintText: 'Search',
//                       contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12.r),
//                         borderSide: BorderSide(color: AppColor.c848585),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
