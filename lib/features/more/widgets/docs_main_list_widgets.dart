// // ignore_for_file: use_build_context_synchronously, avoid_print

// import 'dart:io';

// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get_utils/get_utils.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
// import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';
// import 'package:url_launcher/url_launcher_string.dart';

// class DocsMainListWidgets extends StatelessWidget {
//   const DocsMainListWidgets({super.key});
//   Future<void> downloadPDF(String url, BuildContext context) async {
//     try {
//       // Ask permission
//       var status = await Permission.storage.request();
//       if (!status.isGranted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Storage permission denied".tr)),
//         );
//         return;
//       }

//       // Extract file name
//       final fileName =
//           url.contains('_') ? url.split('_').last : url.split('/').last;

//       // Download directory
//       Directory dir;
//       if (Platform.isAndroid) {
//         dir = Directory('/storage/emulated/0/Download');
//       } else {
//         dir = await getApplicationDocumentsDirectory();
//       }

//       final savePath = '${dir.path}/$fileName';
//       Dio dio = Dio();

//       await dio.download(
//         url,
//         savePath,
//         onReceiveProgress: (received, total) {
//           if (total != -1) {
//             print(
//                 "Download progress: ${(received / total * 100).toStringAsFixed(0)}%");
//           }
//         },
//       );

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Downloaded to: $savePath")),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Failed to download PDF".tr)),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: GetMainDocsListRXObj.dataFetcher,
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
//             child: Text('No data available'.tr),
//           );
//         }
//         final docsMainList = snapshot.data?.data;
//         if (docsMainList == null) {
//           return Center(
//             child: Text('No Docs List available'.tr),
//           );
//         }

//         return SizedBox(
//           height: 560.h,
//           child: ListView.builder(
//             shrinkWrap: true,
//             primary: false,
//             itemCount: docsMainList.documents!.length,
//             itemBuilder: (context, index) {
//               final docsListDataData = docsMainList.documents!;
//               final docsListId = docsListDataData[index].id;

//               final fileUrl = docsListDataData[index].file.toString();

//               final fileName = fileUrl.contains('_')
//                   ? fileUrl.split('_').last
//                   : fileUrl.split('/').last;
//               return Padding(
//                 padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12),
//                 child: Container(
//                   height: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10.r),
//                     border: Border.all(
//                       color: AppColor.c848585.withValues(alpha: 0.2),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Row(
//                       children: [
//                         SvgPicture.asset(AppIcons.pdf),
//                         UIHelper.horizontalSpace(16.w),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             // Text(docsListData[index].id.toString()),
//                             // Text("$customerId"),
//                             Flexible(
//                               child: Text(
//                                 fileName,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                             SizedBox(
//                               width: MediaQuery.of(context).size.width / 1.3,
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   GestureDetector(
//                                     onTap: () async {
//                                       final url = fileUrl;
//                                       final bool launched =
//                                           await launchUrlString(
//                                         url,
//                                         mode: LaunchMode.externalApplication,
//                                       );

//                                       if (!launched) {
//                                         ScaffoldMessenger.of(context)
//                                             .showSnackBar(
//                                           SnackBar(
//                                               content:
//                                                   Text('Could not open PDF')),
//                                         );
//                                       }
//                                     },
//                                     child: Text('View'.tr,
//                                         style: TextFontStyle
//                                             .textStyle14PoppinsW400
//                                             .copyWith(color: AppColor.c464EFF)),
//                                   ),
//                                   GestureDetector(
//                                     onTap: () => downloadPDF(fileUrl, context),
//                                     child: Text(
//                                       'Download'.tr,
//                                       style: TextFontStyle
//                                           .textStyle14PoppinsW400
//                                           .copyWith(color: AppColor.c464EFF),
//                                     ),
//                                   ),
//                                   GestureDetector(
//                                     onTap: () async {
//                                       if (docsListId != null) {
//                                         showDialog(
//                                           context: context,
//                                           builder: (context) =>
//                                               loadingIndicatorCircle(
//                                                   context: context),
//                                         );
//                                         await MainDocsDeleteRxObj
//                                             .mainDocsDelete(docsListId);
//                                         Navigator.of(context,
//                                                 rootNavigator: true)
//                                             .pop();
//                                       }
//                                     },
//                                     child: Text('Delete'.tr,
//                                         style: TextFontStyle
//                                             .textStyle14PoppinsW400
//                                             .copyWith(color: AppColor.c464EFF)),
//                                   ),
//                                   TextButton(
//                                     onPressed: () async {
//                                       await Share.share(
//                                         "Here is the document: $fileUrl",
//                                         subject: "Shared Document",
//                                       );
//                                     },
//                                     child: Text(
//                                       'Share'.tr,
//                                       style: TextFontStyle
//                                           .textStyle14PoppinsW400
//                                           .copyWith(color: AppColor.c464EFF),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
// }

// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';
import 'package:url_launcher/url_launcher_string.dart';

class DocsMainListWidgets extends StatelessWidget {
  const DocsMainListWidgets({super.key});

  Future<void> downloadPDF(String url, BuildContext context) async {
    try {
      // Ask permission
      var status = await Permission.storage.request();
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Storage permission denied".tr)),
        );
        return;
      }

      // Extract file name
      final fileName =
          url.contains('_') ? url.split('_').last : url.split('/').last;

      // Download directory
      Directory dir;
      if (Platform.isAndroid) {
        dir = Directory('/storage/emulated/0/Download');
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      final savePath = '${dir.path}/$fileName';
      Dio dio = Dio();

      await dio.download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print(
                "Download progress: ${(received / total * 100).toStringAsFixed(0)}%");
          }
        },
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Downloaded to: $savePath")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to download PDF".tr)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: GetMainDocsListRXObj.dataFetcher,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColor.c5F57FF,
            ),
          );
        }

        // ✅ MODIFIED: simplified error message
        if (snapshot.hasError) {
          return Center(
            child: Text('No document availlable'.tr),
          );
        }

        // ✅ MODIFIED: better null check for empty data
        if (!snapshot.hasData || snapshot.data == null) {
          return Center(
            child: Text('No docs available'.tr),
          );
        }

        final docsMainList = snapshot.data?.data;

        // ✅ MODIFIED: check if documents list is null or empty
        if (docsMainList == null ||
            docsMainList.documents == null ||
            docsMainList.documents!.isEmpty) {
          return Center(
            child: Text('No docs available'.tr),
          );
        }

        // ✅ MODIFIED: safe final list variable
        final docsListDataData = docsMainList.documents!;

        return SizedBox(
          height: 560.h,
          child: ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: docsListDataData.length,
            itemBuilder: (context, index) {
              final docsListId = docsListDataData[index].id;
              final fileUrl = docsListDataData[index].file.toString();

              final fileName = fileUrl.contains('_')
                  ? fileUrl.split('_').last
                  : fileUrl.split('/').last;

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12),
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColor.c848585.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        SvgPicture.asset(AppIcons.pdf),
                        UIHelper.horizontalSpace(16.w),
                        Expanded(
                          // ✅ MODIFIED: wrapped in Expanded for safe layout
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Flexible(
                                child: Text(
                                  fileName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width / 1.3,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        final bool launched =
                                            await launchUrlString(
                                          fileUrl,
                                          mode: LaunchMode.externalApplication,
                                        );
                                        if (!launched) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                                content:
                                                    Text('Could not open PDF')),
                                          );
                                        }
                                      },
                                      child: Text('View'.tr,
                                          style: TextFontStyle
                                              .textStyle14PoppinsW400
                                              .copyWith(
                                                  color: AppColor.c464EFF)),
                                    ),
                                    GestureDetector(
                                      onTap: () =>
                                          downloadPDF(fileUrl, context),
                                      child: Text(
                                        'Download'.tr,
                                        style: TextFontStyle
                                            .textStyle14PoppinsW400
                                            .copyWith(color: AppColor.c464EFF),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () async {
                                        if (docsListId != null) {
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                loadingIndicatorCircle(
                                                    context: context),
                                          );
                                          await MainDocsDeleteRxObj
                                              .mainDocsDelete(docsListId);
                                          Navigator.of(context,
                                                  rootNavigator: true)
                                              .pop();
                                        }
                                      },
                                      child: Text('Delete'.tr,
                                          style: TextFontStyle
                                              .textStyle14PoppinsW400
                                              .copyWith(
                                                  color: AppColor.c464EFF)),
                                    ),
                                    TextButton(
                                      onPressed: () async {
                                        await Share.share(
                                          "Here is the document: $fileUrl",
                                          subject: "Shared Document",
                                        );
                                      },
                                      child: Text(
                                        'Share'.tr,
                                        style: TextFontStyle
                                            .textStyle14PoppinsW400
                                            .copyWith(color: AppColor.c464EFF),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
