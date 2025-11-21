// ignore_for_file: use_build_context_synchronously, avoid_print, deprecated_member_use

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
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

class CustomerDocsListWidgets extends StatelessWidget {
  const CustomerDocsListWidgets({super.key});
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
        SnackBar(content: Text("Failed to download".tr)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: getGetCustomerDocsListRXObj.dataFetcher,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColor.c5F57FF,
            ),
          );
        }

        // Show error if there is one
        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        // Check if data is null
        if (!snapshot.hasData || snapshot.data == null) {
          return Center(
            child: Text('No data available'.tr),
          );
        }
        final docsList = snapshot.data?.data;
        if (docsList == null) {
          return Center(
            child: Text('No Docs List available'.tr),
          );
        }

        return SizedBox(
          height: 500.h,
          child: ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: docsList.documents!.length,
            itemBuilder: (context, index) {
              final docsListData = docsList.documents!;
              final docsListId = docsListData[index].id;

              final fileUrl = docsListData[index].file.toString();
              final customerId = getGetCustomerContactDetailsListRXObj
                  .dataFetcher.value.data!.customer!.id;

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
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Builder(
                          builder: (_) {
                            final isPdf =
                                fileUrl.toLowerCase().endsWith('.pdf');
                            final isImage =
                                fileUrl.toLowerCase().endsWith('.jpg') ||
                                    fileUrl.toLowerCase().endsWith('.jpeg') ||
                                    fileUrl.toLowerCase().endsWith('.png') ||
                                    fileUrl.toLowerCase().endsWith('.gif');

                            if (isPdf) {
                              return SvgPicture.asset(AppIcons.pdf);
                            } else if (isImage) {
                              return SvgPicture.asset(AppIcons.galary);
                            } else {
                              return Icon(
                                Icons.insert_drive_file, // 📄 Default file icon
                                size: 40.w,
                                color: AppColor.c848585,
                              );
                            }
                          },
                        ),
                        // SvgPicture.asset(AppIcons.pdf),
                        UIHelper.horizontalSpace(16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // Text(docsListData[index].id.toString()),
                              // Text("$customerId"),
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
                                        final url = fileUrl;
                                        final bool launched =
                                            await launchUrlString(
                                          url,
                                          mode: LaunchMode.externalApplication,
                                        );

                                        if (!launched) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                                content: Text(
                                                    'Could not open PDF'.tr)),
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
                                        // ignore: unnecessary_null_comparison
                                        if (docsListId != null &&
                                            customerId != null) {
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                loadingIndicatorCircle(
                                                    context: context),
                                          );
                                          await getCustomerDocsDeleteRxObj
                                              .docsDelete(
                                                  docsListId, customerId);

                                          await getGetCustomerDocsListRXObj
                                              .getAllCustomerDocsList(
                                                  customerId);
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
                                    GestureDetector(
                                      onTap: () async {
                                        if (docsListId != null &&
                                            customerId != null) {
                                          final response =
                                              await GetCustomerDocsShareRXObj
                                                  .getAllCustomerDocsShare(
                                                      docsListId, customerId);

                                          if (response.data != null) {
                                            final String fileUrl =
                                                response.data!.file ?? "";

                                            // Show popup with the file URL
                                            showDialog(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                title: Text(
                                                  "Document Link".tr,
                                                  style: TextFontStyle
                                                      .textStyle20PoppinsW600,
                                                ),
                                                content: SelectableText(
                                                    fileUrl), // so user can copy
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.of(context)
                                                            .pop(),
                                                    child: Text(
                                                      "Close".tr,
                                                      style: TextFontStyle
                                                          .textStyleur12c4A90E2banistsW400
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900),
                                                    ),
                                                  ),
                                                  TextButton(
                                                    onPressed: () async {
                                                      Navigator.of(context)
                                                          .pop();
                                                      await Share.share(
                                                        "Here is the document: $fileUrl",
                                                        subject:
                                                            "Shared Document",
                                                      );
                                                    },
                                                    child: Text(
                                                      "Share".tr,
                                                      style: TextFontStyle
                                                          .textStyleur12c4A90E2banistsW400
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                  content: Text(
                                                      "Failed to get document link"
                                                          .tr)),
                                            );
                                          }
                                        }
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
