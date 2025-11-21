// // ignore_for_file: unused_local_variable

// import 'dart:io';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
// import 'package:thibaudbdx_flutter/features/more/widgets/docs_main_list_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class ProspectPersolnalDocScreen extends StatefulWidget {
//   const ProspectPersolnalDocScreen({super.key});

//   @override
//   State<ProspectPersolnalDocScreen> createState() =>
//       _ProspectPersolnalDocScreenState();
// }

// class _ProspectPersolnalDocScreenState
//     extends State<ProspectPersolnalDocScreen> {
//   List<File> selectedFiles = [];

//   Future<void> pickFiles(Function setModalState) async {
//     try {
//       FilePickerResult? result = await FilePicker.platform.pickFiles(
//         type: FileType.any,
//         allowMultiple: true,
//       );

//       if (result != null) {
//         setModalState(() {
//           selectedFiles = result.paths.map((path) => File(path!)).toList();
//         });
//       }
//     } catch (e) {
//       print("Error picking files: $e");
//     }
//   }

//   String formatFileSize(int bytes) {
//     if (bytes <= 0) return "0 KB";
//     final kb = bytes / 1024;
//     if (kb < 1024) {
//       return "${kb.toStringAsFixed(2)} KB";
//     } else {
//       return "${(kb / 1024).toStringAsFixed(2)} MB";
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.c5F57FF,
//       appBar: CustomAppBar(
//         title: 'Docs',
//         onCall: () {
//           NavigationService.goBack();
//         },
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
//           child: Column(
//             children: [
//               DocsMainListWidgets(),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: CustomFloatingActionButton(
//         onTap: () {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: false,
//             backgroundColor: Colors.transparent,
//             builder: (context) {
//               return StatefulBuilder(
//                 builder: (context, setModalState) {
//                   return DraggableScrollableSheet(
//                     initialChildSize: 0.6,
//                     minChildSize: 0.4,
//                     maxChildSize: 0.95,
//                     builder: (_, controller) => Stack(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.vertical(
//                               top: Radius.circular(10.r),
//                             ),
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.all(8.0),
//                             child: Column(
//                               children: [
//                                 Flexible(
//                                   child: ListView.builder(
//                                     controller: controller,
//                                     itemCount: selectedFiles.length,
//                                     itemBuilder: (_, index) {
//                                       final file = selectedFiles[index];
//                                       return ListTile(
//                                         leading: const Icon(
//                                           Icons.check_box,
//                                           color: Colors.green,
//                                         ),
//                                         title: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Text(file.path.split('/').last),
//                                             Text(
//                                               formatFileSize(
//                                                 file.lengthSync(),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 0,
//                           child: Container(
//                             height: 100,
//                             width: MediaQuery.of(context).size.width,
//                             decoration: BoxDecoration(
//                               color: AppColor.c5F57FF,
//                               borderRadius: BorderRadius.only(
//                                 topLeft: Radius.circular(10.r),
//                                 topRight: Radius.circular(10.r),
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsets.all(16.h),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   // Cancel
//                                   InkWell(
//                                     onTap: () {
//                                       NavigationService.goBack();
//                                     },
//                                     child: Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         SvgPicture.asset(
//                                           AppIcons.delete,
//                                           colorFilter: ColorFilter.mode(
//                                             AppColor.cFFFFFF,
//                                             BlendMode.srcIn,
//                                           ),
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         Text(
//                                           'Cancel',
//                                           style: TextFontStyle
//                                               .textStyle10PoppinsW400,
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                   // Upload
//                                   InkWell(
//                                     onTap: () async {
//                                       await pickFiles(setModalState);
//                                     },
//                                     child: Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         SvgPicture.asset(
//                                           AppIcons.upload,
//                                           colorFilter: ColorFilter.mode(
//                                             AppColor.cFFFFFF,
//                                             BlendMode.srcIn,
//                                           ),
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         Text(
//                                           'Upload',
//                                           style: TextFontStyle
//                                               .textStyle10PoppinsW400,
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                   // Save
//                                   InkWell(
//                                     onTap: () async {
//                                       await UserDocsCreateRxObj.UserDocCreate(
//                                         file: selectedFiles,
//                                       );
//                                       await GetMainDocsListRXObj
//                                           .getAllCustomerDocsList();
//                                     },
//                                     child: Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         Image.asset(
//                                           AppImages.save,
//                                           height: 25.h,
//                                           width: 25.w,
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         Text(
//                                           'Save',
//                                           style: TextFontStyle
//                                               .textStyle10PoppinsW400,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               );
//             },
//           );
//         },
//         icons: AppImages.link,
//       ),
//     );
//   }
// }

// ignore_for_file: unused_local_variable

import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/docs_main_list_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ProspectPersolnalDocScreen extends StatefulWidget {
  const ProspectPersolnalDocScreen({super.key});

  @override
  State<ProspectPersolnalDocScreen> createState() =>
      _ProspectPersolnalDocScreenState();
}

class _ProspectPersolnalDocScreenState
    extends State<ProspectPersolnalDocScreen> {
  List<File> selectedFiles = [];

  /// pick files
  Future<void> pickFiles(Function setModalState) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: true,
      );

      if (result != null) {
        setModalState(() {
          selectedFiles = result.paths.map((path) => File(path!)).toList();
        });
      }
    } catch (e) {
      print("Error picking files: $e");
    }
  }

  /// format bytes to KB/MB
  String formatFileSize(int bytes) {
    if (bytes <= 0) return "0 KB";
    final kb = bytes / 1024;
    if (kb < 1024) {
      return "${kb.toStringAsFixed(2)} KB";
    } else {
      return "${(kb / 1024).toStringAsFixed(2)} MB";
    }
  }

  /// calculate total docs size from DocsMainListWidgets
  /// NOTE: Replace this with actual docs list data when you integrate API
  int calculateDocsTotalSize(List<File> docs) {
    int total = 0;
    for (var file in docs) {
      if (file.existsSync()) {
        total += file.lengthSync();
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    // For now I use selectedFiles as dummy docs list
    int totalBytes = calculateDocsTotalSize(selectedFiles);
    double totalMB = totalBytes / (1024 * 1024);
    // double totalMB = 100011101 / (1024 * 1024);
    double maxStorageMB = 1024; // 1 GB
    double remainingMB = maxStorageMB - totalMB;
    double progress = (totalMB / maxStorageMB).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Docs'.tr,
        onCall: () {
          NavigationService.goBack();
        },
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40.r),
              topRight: Radius.circular(40.r),
            ),
          ),
          child: Column(
            children: [
              /// 📊 Storage Usage Card (Above Docs List)
              // Container(
              //   margin: EdgeInsets.all(16),
              //   padding: EdgeInsets.all(12),
              //   decoration: BoxDecoration(
              //     color: AppColor.c5F57FF,
              //     borderRadius: BorderRadius.circular(12.r),
              //   ),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(
              //         "Storage Usage",
              //         style: TextStyle(
              //           color: Colors.white,
              //           fontSize: 14.sp,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //       SizedBox(height: 8.h),
              //       LinearProgressIndicator(
              //         value: progress,
              //         backgroundColor: AppColor.cFFFFFF,
              //         color: Colors.green,
              //         minHeight: 8,
              //       ),
              //       SizedBox(height: 8.h),
              //       Text(
              //         "Used: ${totalMB.toStringAsFixed(2)} MB",
              //         style: TextStyle(color: Colors.white, fontSize: 12.sp),
              //       ),
              //       Text(
              //         "Remaining: ${remainingMB.toStringAsFixed(2)} MB of 1 GB",
              //         style: TextStyle(color: Colors.white, fontSize: 12.sp),
              //       ),
              //     ],
              //   ),
              // ),

              /// 📄 Your Docs List
              Expanded(
                child: DocsMainListWidgets(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CustomFloatingActionButton(
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: false,
            backgroundColor: Colors.transparent,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, setModalState) {
                  return DraggableScrollableSheet(
                    initialChildSize: 0.6,
                    minChildSize: 0.4,
                    maxChildSize: 0.95,
                    builder: (_, controller) => Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(10.r),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Flexible(
                                  child: ListView.builder(
                                    controller: controller,
                                    itemCount: selectedFiles.length,
                                    itemBuilder: (_, index) {
                                      final file = selectedFiles[index];
                                      return ListTile(
                                        leading: const Icon(
                                          Icons.check_box,
                                          color: Colors.green,
                                        ),
                                        title: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(file.path.split('/').last),
                                            Text(formatFileSize(
                                              file.lengthSync(),
                                            )),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        /// bottom buttons
                        Positioned(
                          bottom: 0,
                          child: Container(
                            height: 100,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: AppColor.c5F57FF,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10.r),
                                topRight: Radius.circular(10.r),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.h),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Cancel
                                  InkWell(
                                    onTap: () {
                                      NavigationService.goBack();
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          AppIcons.delete,
                                          colorFilter: ColorFilter.mode(
                                            AppColor.cFFFFFF,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        Text(
                                          'Cancel'.tr,
                                          style: TextFontStyle
                                              .textStyle10PoppinsW400,
                                        )
                                      ],
                                    ),
                                  ),
                                  // Upload
                                  InkWell(
                                    onTap: () async {
                                      await pickFiles(setModalState);
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          AppIcons.upload,
                                          colorFilter: ColorFilter.mode(
                                            AppColor.cFFFFFF,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        Text(
                                          'Upload'.tr,
                                          style: TextFontStyle
                                              .textStyle10PoppinsW400,
                                        )
                                      ],
                                    ),
                                  ),
                                  // Save
                                  InkWell(
                                    onTap: () async {
                                      await UserDocsCreateRxObj.UserDocCreate(
                                        file: selectedFiles,
                                      );
                                      await GetMainDocsListRXObj
                                          .getAllCustomerDocsList();
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          AppImages.save,
                                          height: 25.h,
                                          width: 25.w,
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        Text(
                                          'Save'.tr,
                                          style: TextFontStyle
                                              .textStyle10PoppinsW400,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
        icons: AppImages.link,
      ),
    );
  }
}
