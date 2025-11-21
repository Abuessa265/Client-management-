import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/import_record_card_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class DataImportExportScreen extends StatefulWidget {
  const DataImportExportScreen({super.key});
  @override
  State<DataImportExportScreen> createState() => _DataImportExportScreenState();
}

class _DataImportExportScreenState extends State<DataImportExportScreen> {
  bool showButtons = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        onCall: () async {
          await NavigationService.goBack();
        },
        title: 'Data Import/ Export'.tr,
      ),
      body: StreamBuilder(
          stream: DataImportListRXObj.dataFetcher,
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
            return Padding(
              padding: EdgeInsets.all(8.h),
              child: ListView.builder(
                  itemCount: dataList.length,
                  itemBuilder: (context, index) {
                    var importData = dataList[index];
                    return ImportRecordCardWidgets(
                      fileName: importData.slug.toString(),
                      dateTime: importData.createdAt.toString(),
                      status: importData.status.toString(),
                      records: int.parse(importData.totalRow.toString()),
                      onViewDetails: () async {
                        await GetDataImportDetailsRXObj.getDataImportDetails(
                            importData.slug.toString());
                        await NavigationService.navigateTo(
                            Routes.importExportDataScreen);
                      },
                    );
                  }),
            );
          }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CustomFloatingActionButton(
        showButtons: showButtons,
        onTap: () {
          NavigationService.navigateTo(Routes.importDataScreen);
        },
        icons: AppImages.add,
      ),
    );
  }
}
