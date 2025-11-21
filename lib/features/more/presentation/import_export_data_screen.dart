// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';
import '../../../assets_helper/app_icons.dart';

class ImportExportDataScreen extends StatefulWidget {
  const ImportExportDataScreen({super.key});
  @override
  State<ImportExportDataScreen> createState() => _ImportExportDataScreenState();
}

class _ImportExportDataScreenState extends State<ImportExportDataScreen> {
  final fileName =
      GetDataImportDetailsRXObj.dataFetcher.value.data?.first.slug ?? '';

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
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Import/export'.tr,
        onCall: () async {
          await NavigationService.goBack();
        },
      ),
      body: SizedBox.expand(
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.cFFFFFF,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(40.r),
                  topLeft: Radius.circular(40.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Search box
                    TextFormField(
                      decoration: InputDecoration(
                        fillColor: AppColor.cFFFFFF,
                        hintText: 'Search...'.tr,
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: AppColor.c848585.withValues(alpha: 0.3),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: AppColor.c848585.withValues(alpha: 0.3),
                          ),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.all(14.h),
                          child: SvgPicture.asset(
                            AppIcons.search,
                          ),
                        ),
                      ),
                    ),

                    UIHelper.verticalSpace(20.h),

                    // Table scrollable both horizontally and vertically
                    Expanded(
                      child: StreamBuilder(
                          stream: GetDataImportDetailsRXObj.dataFetcher,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            }
                            if (snapshot.hasError) {
                              return Center(
                                  child: Text('Error: ${snapshot.error}'));
                            }
                            final dataList = snapshot.data?.data;
                            if (dataList == null || dataList.isEmpty) {
                              return Center(
                                  child: Text('No data list found.'.tr));
                            }
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: DataTable(
                                    headingRowColor: MaterialStateProperty.all(
                                        Colors.grey.shade200),
                                    columnSpacing: 30.w,
                                    border: TableBorder.all(
                                        color: Colors.grey.shade300,
                                        width: 0.5),
                                    columns: [
                                      DataColumn(
                                          label: Text("No. document".tr)),
                                      DataColumn(label: Text("Date".tr)),
                                      DataColumn(label: Text("Client Name".tr)),
                                      DataColumn(label: Text("Quantity".tr)),
                                      DataColumn(label: Text("Label".tr)),
                                      DataColumn(label: Text("Net Cost".tr)),
                                      DataColumn(label: Text("Net Amount".tr)),
                                      DataColumn(
                                          label: Text("Amount Incl. Tax".tr)),
                                    ],
                                    rows: dataList
                                        .map<DataRow>((row) => DataRow(cells: [
                                              DataCell(
                                                Text(row.documentNumber != null
                                                    ? row.documentNumber
                                                        .toString()
                                                    : "No data".tr),
                                              ),
                                              DataCell(Text(row.date != null
                                                  ? DateTimeUtils.toUiDate(
                                                      row.date)
                                                  : "No data".tr)),
                                              DataCell(Text(row.customerName ??
                                                  "No data".tr)),
                                              DataCell(Text(row.quantity ??
                                                  "No data".tr)),
                                              DataCell(Text(
                                                  row.label ?? "No data".tr)),
                                              DataCell(Text(row.unitPrice ??
                                                  "No data".tr)),
                                              DataCell(Text(row.amountHt ??
                                                  "No data".tr)),
                                              DataCell(Text(row.amountTtc ??
                                                  "No data".tr)),
                                            ]))
                                        .toList()),
                              ),
                            );
                          }),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CustomSaveButton(
                            btnText: 'Delete'.tr,
                            onCall: () async {
                              await DataImportDeleteRxObj.tastingDelete(
                                  fileName);
                              await DataImportListRXObj.getDataImportList();
                              await NavigationService.goBack();
                            },
                            btnColor: AppColor.cE52F1D,
                          ),
                        ),
                        UIHelper.horizontalSpace(10.w),
                        Expanded(
                          child: CustomSaveButton(
                            btnText: 'Export'.tr,
                            onCall: () async {
                              final data =
                                  await DataExportRxObj.dataExport(fileName);

                              if (data.success == true) {
                                await showDialog<bool>(
                                  context: context,
                                  builder: (context) => StreamBuilder(
                                      stream: DataExportRxObj.dataFetcher,
                                      builder: (context, snapshot) {
                                        if (!snapshot.hasData) {
                                          return const Center(
                                            child: CircularProgressIndicator(),
                                          );
                                        }

                                        final fileLink = snapshot
                                            .data!.downloadLink
                                            .toString();
                                        return AlertDialog(
                                          title:
                                              Text('Are you want to download?'),
                                          actions: [
                                            TextButton(
                                                onPressed: () async {
                                                  await NavigationService
                                                      .goBack();
                                                },
                                                child: const Text("No")),
                                            GestureDetector(
                                              onTap: () async {
                                                downloadPDF(fileLink, context);
                                                await Future.delayed(
                                                    Duration(seconds: 1), () {
                                                  NavigationService.goBack();
                                                });
                                              },
                                              child: Text(
                                                'Yes',
                                                style: TextFontStyle
                                                    .textStyle14PoppinsW400
                                                    .copyWith(
                                                        color:
                                                            AppColor.c464EFF),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          data.message ?? "Export failed")),
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(20.h)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
