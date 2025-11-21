import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ImportFromCsvScreen extends StatefulWidget {
  const ImportFromCsvScreen({super.key});

  @override
  State<ImportFromCsvScreen> createState() => _ImportFromCsvScreenState();
}

class _ImportFromCsvScreenState extends State<ImportFromCsvScreen> {
  final _formKey = GlobalKey<FormState>();
  String? selectedFileName;
  File? selectedCsvFile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Import from csv file',
        onCall: () {
          NavigationService.goBack;
        },
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40.r),
              topLeft: Radius.circular(40.r),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _formKey,
              autovalidateMode:
                  AutovalidateMode.onUserInteraction, // Add this line
              child: Column(
                children: [
                  UIHelper.verticalSpace(20.h),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: AppColor.c000000.withOpacity(0.2),
                          style: BorderStyle.solid,
                          width: 1),
                      borderRadius: BorderRadius.circular(12),
                      color: AppColor.cFFFFFF,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          AppIcons.uploadNew,
                        ),
                        UIHelper.verticalSpace(12.h),
                        Text(
                          "Upload your file",
                          style: TextFontStyle.textStyle16c848585EpoppinsW600
                              .copyWith(color: AppColor.c000000),
                        ),
                        UIHelper.verticalSpace(6.h),
                        Text(
                          "Drag & drop your Excel or CSV file here",
                          style:
                              TextStyle(fontSize: 14, color: Colors.grey[600]),
                        ),
                        UIHelper.verticalSpace(16.h),
                        CustomSaveButton(
                          btnText: 'Browse Files',
                          onCall: () async {
                            FilePickerResult? result =
                                await FilePicker.platform.pickFiles(
                              type: FileType.custom,
                              allowedExtensions: ['csv', 'xlsx', 'xls'],
                            );
                            if (result != null &&
                                result.files.single.path != null) {
                              setState(() {
                                selectedCsvFile =
                                    File(result.files.single.path!);
                                selectedFileName = result.files.single.name;
                              });
                              _formKey.currentState?.validate();
                            }
                          },
                        ),
                      ],
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  /// If file selected → show file name, else show supported formats
                  selectedFileName == null
                      ? Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12.h),
                          decoration: BoxDecoration(
                            color: AppColor.cEFF6FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.info_outline, color: Colors.blue),
                              UIHelper.horizontalSpace(8.h),
                              Expanded(
                                child: Text(
                                  "Supported formats: .xlsx, .xls, .csv files up to 10MB",
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.blue),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12.h),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.insert_drive_file,
                                  color: Colors.green),
                              UIHelper.verticalSpace(8.h),
                              Expanded(
                                child: Text(
                                  selectedFileName!,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.close, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    selectedFileName = null; // reset
                                  });
                                },
                              ),
                            ],
                          ),
                        ),

                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: CustomCancelButton(btnText: 'Cancel')),
                      UIHelper.horizontalSpace(12.w),
                      Expanded(
                        child: CustomSaveButton(
                          btnText: 'Save',
                          onCall: () async {
                            if (_formKey.currentState!.validate()) {
                              bool result = await ImportCsvFileRxObj.ImportCsv(
                                  file: selectedCsvFile);

                              if (result) {
                                ToastUtil.showShortToast('CSV File Imported');
                                NavigationService.goBack;
                              } else {
                                ToastUtil.showShortToast('CSV File not Import');
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
