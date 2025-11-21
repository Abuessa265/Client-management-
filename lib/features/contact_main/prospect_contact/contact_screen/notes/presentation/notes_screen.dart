// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
// import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

// import '../../../../../../assets_helper/app_icons.dart';

// class NotesScreen extends StatefulWidget {
//   const NotesScreen({super.key});

//   @override
//   State<NotesScreen> createState() => _NotesScreenState();
// }

// class _NotesScreenState extends State<NotesScreen> {
//   bool showButtons = false;
//   int? selectedButtonIndex;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       backgroundColor: AppColor.cFFFFFF,
//       appBar: CustomAppBar(
//         title: 'Notes',
//         onCall: () {
//           NavigationService.goBack;
//         },
//       ),
//       body: SizedBox.expand(
//         child: Stack(
//           children: [
//             Positioned(
//               top: 220,
//               left: MediaQuery.of(context).size.width / 2 - 190.w,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
//                 decoration: BoxDecoration(
//                   color: AppColor.cF4F4F6, // gray background
//                   borderRadius:
//                       BorderRadius.circular(12), // rounded edges (optional)
//                 ),
//                 child: Column(
//                   children: [
//                     buildLoginButton(
//                       index: 0,
//                       title: "Add Text Note",
//                       iconPath: AppIcons.text_icon,
//                       onTap: () {
//                         NavigationService.navigateTo(Routes.textNoteScreen);
//                       },
//                     ),
//                     UIHelper.verticalSpace(10.h),
//                     buildLoginButton(
//                         index: 1,
//                         title: "Add Voice Note",
//                         iconPath: AppIcons.voice,
//                         onTap: () {
//                           NavigationService.navigateTo(Routes.voiceNoteScreen);
//                         }),
//                   ],
//                 ),
//               ),
//             ),
         
         
//           ],
//         ),
//       ),
//       // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       // floatingActionButton: CustomFloatingActionButton(
//       //   showButtons: showButtons,
//       //   onTap: () {
//       //     setState(() {
//       //       showButtons = !showButtons;
//       //     });
//       //   },
//       //   icons: AppImages.add,
//       // ),
//     );
//   }

//   Widget buildLoginButton({
//     required String title,
//     required int index,
//     required VoidCallback onTap,
//     required String iconPath,
//   }) {
//     final bool isSelected = selectedButtonIndex == index;

//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Container(
//           margin: EdgeInsets.only(left: 50.w),
//           child: ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 selectedButtonIndex = index;
//               });
//               onTap();
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: isSelected ? AppColor.c5F57FF : AppColor.cFFFFFF,
//               minimumSize: Size(300.w, 45.h),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(25.r),
//                 side: BorderSide(
//                   color: isSelected ? AppColor.c5F57FF : AppColor.cDFE1E7,
//                   width: 1.5,
//                 ),
//               ),
//             ),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(left: 10.w),
//                 child: Text(
//                   title,
//                   style: TextFontStyle.textStyle14PoppinsW400.copyWith(
//                     color: isSelected ? Colors.white : AppColor.c848585,
//                     fontSize: 14.sp,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Positioned(
//           left: 0,
//           top: 5.h,
//           child: Container(
//             padding: EdgeInsets.all(5.r),
//             decoration: BoxDecoration(
//               color: isSelected ? AppColor.c5F57FF : AppColor.cFFFFFF,
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: isSelected ? AppColor.c5F57FF : AppColor.cDFE1E7,
//                 width: 1,
//               ),
//             ),
//             child: SvgPicture.asset(
//               iconPath,
//               height: 26.h,
//               // ignore: deprecated_member_use
//               color: isSelected ? Colors.white : AppColor.c848585,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

// }
