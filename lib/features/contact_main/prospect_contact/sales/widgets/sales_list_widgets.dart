// import 'dart:io';

// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
// import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class SalesListWidgets extends StatefulWidget {
//   const SalesListWidgets({super.key});

//   @override
//   State<SalesListWidgets> createState() => _SalesListWidgetsState();
// }

// class _SalesListWidgetsState extends State<SalesListWidgets> {
//   final customerId = getGetCustomerContactDetailsListRXObj
//       .dataFetcher.value.data!.customer!.id;
//   Future<void> downloadPDF(String url, BuildContext context) async {
//     try {
//       // Ask permission
//       var status = await Permission.storage.request();
//       if (!status.isGranted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Storage permission denied")),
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
//         SnackBar(content: Text("Failed to download PDF")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 12.w),
//       child: Column(
//         children: [
//           SizedBox(
//             height: 500.h,
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     CustomSaveButton(
//                       btnColor: AppColor.c36B37E,
//                       btnText: 'Export',
//                       onCall: () async {
//                         final data = await SalesDataExportRxObj.dataExportSalse(
//                             int.parse(customerId.toString()));

//                         if (data.success == true) {
//                           await showDialog<bool>(
//                             context: context,
//                             builder: (context) => StreamBuilder(
//                                 stream: SalesDataExportRxObj.dataFetcher,
//                                 builder: (context, snapshot) {
//                                   if (!snapshot.hasData) {
//                                     return const Center(
//                                       child: CircularProgressIndicator(),
//                                     );
//                                   }

//                                   final fileLink =
//                                       snapshot.data!.downloadLink.toString();
//                                   return AlertDialog(
//                                     title: Text('Are you want to download?'),
//                                     actions: [
//                                       TextButton(
//                                           onPressed: () async {
//                                             await NavigationService.goBack();
//                                           },
//                                           child: const Text("No")),
//                                       GestureDetector(
//                                         onTap: () async {
//                                           downloadPDF(fileLink, context);
//                                           await Future.delayed(
//                                               Duration(seconds: 1), () {
//                                             NavigationService.goBack();
//                                           });
//                                         },
//                                         child: Text(
//                                           'Yes',
//                                           style: TextFontStyle
//                                               .textStyle14PoppinsW400
//                                               .copyWith(
//                                                   color: AppColor.c464EFF),
//                                         ),
//                                       ),
//                                     ],
//                                   );
//                                 }),
//                           );
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                                 content: Text(data.message ?? "Export failed")),
//                           );
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//                 UIHelper.verticalSpace(10.h),
//                 Expanded(
//                   child: StreamBuilder(
//                       stream: GetDataImportDetailsSalesRXObj.dataFetcher,
//                       builder: (context, snapshot) {
//                         if (snapshot.connectionState ==
//                             ConnectionState.waiting) {
//                           return const Center(
//                               child: CircularProgressIndicator());
//                         }
//                         if (snapshot.hasError) {
//                           return Center(
//                               child: Text('Error: ${snapshot.error}'));
//                         }
//                         final dataList = snapshot.data?.data;
//                         if (dataList == null || dataList.isEmpty) {
//                           return const Center(
//                               child: Text('No data list found.'));
//                         }
//                         return SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: SingleChildScrollView(
//                             scrollDirection: Axis.vertical,
//                             child: DataTable(
//                                 headingRowColor: MaterialStateProperty.all(
//                                     Colors.grey.shade200),
//                                 columnSpacing: 30.w,
//                                 border: TableBorder.all(
//                                     color: Colors.grey.shade300, width: 0.5),
//                                 columns: const [
//                                   DataColumn(label: Text("No. document")),
//                                   DataColumn(label: Text("Date")),
//                                   DataColumn(label: Text("Client Name")),
//                                   DataColumn(label: Text("Quantity")),
//                                   DataColumn(label: Text("Label")),
//                                   DataColumn(label: Text("Net Cost")),
//                                   DataColumn(label: Text("Net Amount")),
//                                   DataColumn(label: Text("Amount Incl. Tax")),
//                                 ],
//                                 rows: dataList
//                                     .map<DataRow>((row) => DataRow(cells: [
//                                           DataCell(
//                                             Text(row.documentNumber != null
//                                                 ? row.documentNumber.toString()
//                                                 : "No data"),
//                                           ),
//                                           DataCell(Text(row.date != null
//                                               ? DateTimeUtils.toUiDate(row.date)
//                                               : "No data")),
//                                           DataCell(Text(
//                                               row.customerName ?? "No data")),
//                                           DataCell(
//                                               Text(row.quantity ?? "No data")),
//                                           DataCell(
//                                               Text(row.label ?? "No data")),
//                                           DataCell(
//                                               Text(row.unitPrice ?? "No data")),
//                                           DataCell(
//                                               Text(row.amountHt ?? "No data")),
//                                           DataCell(
//                                               Text(row.amountTtc ?? "No data")),
//                                         ]))
//                                     .toList()),
//                           ),
//                         );
//                       }),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class SalesListWidgets extends StatefulWidget {
  const SalesListWidgets({super.key});

  @override
  State<SalesListWidgets> createState() => _SalesListWidgetsState();
}

class _SalesListWidgetsState extends State<SalesListWidgets> {
  final customerId = getGetCustomerContactDetailsListRXObj
      .dataFetcher.value.data!.customer!.id;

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
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        children: [
          SizedBox(
            height: 500.h,
            child: Column(
              children: [
                /// ✅ Export button only show if data available
                StreamBuilder(
                  stream: GetDataImportDetailsSalesRXObj.dataFetcher,
                  builder: (context, snapshot) {
                    final dataList = snapshot.data?.data;

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    }
                    if (dataList == null || dataList.isEmpty) {
                      return const SizedBox(); // Hide Export if no data
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomSaveButton(
                          btnColor: AppColor.c36B37E,
                          btnText: 'Export'.tr,
                          onCall: () async {
                            final data =
                                await SalesDataExportRxObj.dataExportSalse(
                                    int.parse(customerId.toString()));

                            if (data.success == true) {
                              await showDialog<bool>(
                                context: context,
                                builder: (context) => StreamBuilder(
                                    stream: SalesDataExportRxObj.dataFetcher,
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
                                        title: Text(
                                            'Are you want to download?'.tr),
                                        actions: [
                                          TextButton(
                                              onPressed: () async {
                                                await NavigationService
                                                    .goBack();
                                              },
                                              child: Text("No".tr)),
                                          GestureDetector(
                                            onTap: () async {
                                              downloadPDF(fileLink, context);
                                              await Future.delayed(
                                                  Duration(seconds: 1), () {
                                                NavigationService.goBack();
                                              });
                                            },
                                            child: Text(
                                              'Yes'.tr,
                                              style: TextFontStyle
                                                  .textStyle14PoppinsW400
                                                  .copyWith(
                                                      color: AppColor.c464EFF),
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
                                        data.message ?? "Export failed".tr)),
                              );
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),

                UIHelper.verticalSpace(10.h),

                Expanded(
                  child: StreamBuilder(
                    stream: GetDataImportDetailsSalesRXObj.dataFetcher,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      final dataList = snapshot.data?.data;
                      if (dataList == null || dataList.isEmpty) {
                        return Center(child: Text('No data list found.'.tr));
                      }
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: DataTable(
                            headingRowColor:
                                MaterialStateProperty.all(Colors.grey.shade200),
                            columnSpacing: 30.w,
                            border: TableBorder.all(
                                color: Colors.grey.shade300, width: 0.5),
                            columns: [
                              DataColumn(label: Text("No. document".tr)),
                              DataColumn(label: Text("Date".tr)),
                              DataColumn(label: Text("Client Name".tr)),
                              DataColumn(label: Text("Quantity".tr)),
                              DataColumn(label: Text("Label".tr)),
                              DataColumn(label: Text("Net Cost".tr)),
                              DataColumn(label: Text("Net Amount".tr)),
                              DataColumn(label: Text("Amount Incl. Tax".tr)),
                            ],
                            rows: dataList
                                .map<DataRow>((row) => DataRow(cells: [
                                      DataCell(Text(row.documentNumber != null
                                          ? row.documentNumber.toString()
                                          : "No data")),
                                      DataCell(Text(row.date != null
                                          ? DateTimeUtils.toUiDate(row.date)
                                          : "No data")),
                                      DataCell(
                                          Text(row.customerName ?? "No data")),
                                      DataCell(Text(row.quantity ?? "No data")),
                                      DataCell(Text(row.label ?? "No data")),
                                      DataCell(
                                          Text(row.unitPrice ?? "No data")),
                                      DataCell(Text(row.amountHt ?? "No data")),
                                      DataCell(
                                          Text(row.amountTtc ?? "No data")),
                                    ]))
                                .toList(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
