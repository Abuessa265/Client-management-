import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_textfield_product.dart';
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

  File? selectedCsvFile;

  // List<File> selectedFiles = [];

  // Future<void> pickFiles() async {
  //   try {
  //     FilePickerResult? result = await FilePicker.platform.pickFiles(
  //       type: FileType.any,
  //       allowMultiple: true,
  //     );

  //     if (result != null) {
  //       setState(() {
  //         // Convert PlatformFiles to Files
  //         selectedFiles = result.paths.map((path) => File(path!)).toList();
  //       });
  //     }
  //   } catch (e) {
  //     print("Error picking files: $e");
  //   }
  // }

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
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                autovalidateMode:
                    AutovalidateMode.onUserInteraction, // Add this line
                child: Column(
                  children: [
                    UIHelper.verticalSpace(20.h),
                    GestureDetector(
                      behavior: HitTestBehavior
                          .opaque, // ensure the entire area of the widgets is tappable,even ti the child is transparent
                      onTap: () async {
                        FilePickerResult? result =
                            await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['csv'],
                        );
                        if (result != null &&
                            result.files.single.path != null) {
                          setState(() {
                            selectedCsvFile = File(result.files.single.path!);
                          });
                          _formKey.currentState?.validate();
                        }
                      },
                      child: IgnorePointer(
                        //if it don't use then GestureDetector it will not work
                        child: CustomTextfieldProduct(
                          readOnly: true,
                          text: selectedCsvFile != null
                              ? selectedCsvFile!.path.split('/').last
                              : 'Select CSV File',
                          suffixIcon: AppImages.csv_file,
                          validator: (_) {
                            if (selectedCsvFile == null) {
                              return 'Please select a CSV file';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(30.h),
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
                                bool result =
                                    await ImportCsvFileRxObj.ImportCsv(
                                        file: selectedCsvFile);

                                if (result) {
                                  ToastUtil.showShortToast('CSV File Imported');
                                  NavigationService.goBack;
                                } else {
                                  ToastUtil.showShortToast(
                                      'CSV File not Import');
                                }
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
          ),
        ),
      ),
    );
  }
}
