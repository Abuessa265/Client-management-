// ignore_for_file: unnecessary_null_comparison, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class TastingDetailsScreen extends StatefulWidget {
  const TastingDetailsScreen({super.key});

  @override
  State<TastingDetailsScreen> createState() => _TastingDetailsScreenState();
}

class _TastingDetailsScreenState extends State<TastingDetailsScreen> {
  final customer_id = getGetCustomerContactDetailsListRXObj
      .dataFetcher.value.data!.customer!.id;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        onCall: () {
          Navigator.pop(context);
        },
        title: 'Tasting Details'.tr,
      ),
      body: StreamBuilder(
        stream: GetProspectTastingDetailsRXObj.dataFetcher,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData ||
              snapshot.data?.data == null ||
              snapshot.data?.data?.tasting == null ||
              snapshot.data?.data?.productList == null) {
            return Center(child: Text('No data available.'.tr));
          }

          final detailsDataTasting = snapshot.data!.data!.tasting!;
          final detailsDataProduct = snapshot.data!.data!.productList!;

          return SingleChildScrollView(
            padding: EdgeInsets.all(24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIHelper.verticalSpace(20.h),
                Text(
                  detailsDataTasting.name.toString(),
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500,
                ),
                UIHelper.verticalSpace(5.h),
                Row(
                  children: [
                    Text(
                      DateTimeUtils.toUiDate(
                          detailsDataTasting.date.toString()),
                      style: TextFontStyle.textStyle10PoppinsW400
                          .copyWith(color: AppColor.c848585),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Text(
                      DateTimeUtils.toUiTime(
                          detailsDataTasting.time.toString()),
                      style: TextFontStyle.textStyle10PoppinsW400
                          .copyWith(color: AppColor.c848585),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  'Tasting Details'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500,
                ),
                UIHelper.verticalSpace(8.h),
                Text(
                  detailsDataTasting.description.toString(),
                  style: TextFontStyle.textStyle10PoppinsW400
                      .copyWith(color: AppColor.c848585),
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  'Product List'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500
                      .copyWith(color: AppColor.c262525),
                ),
                UIHelper.verticalSpace(11.h),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 11.w, vertical: 11.h),
                  decoration: BoxDecoration(color: AppColor.cFAFAFA),
                  child: ListView.separated(
                    itemCount: detailsDataProduct.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) => UIHelper.verticalSpace(11.h),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: AppColor.cEBF0FF,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 9.h, vertical: 15.h),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${index + 1}. ${detailsDataProduct[index].wineName ?? ''}',
                                  style: TextFontStyle.textStyle14PoppinsW400
                                      .copyWith(color: AppColor.c484848),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                UIHelper.verticalSpace(40.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomSaveButton(
                        btnText: 'Delete'.tr,
                        btnColor: AppColor.cE52F1D,
                        onCall: () async {
                          final result = TastingDeleteRxObj.tastingDelete(
                              detailsDataTasting.id!, customer_id!);
                          if (result != null) {
                            await GetProspectTastingListRXObj.getAllTastingList(
                                customer_id!);
                            NavigationService.goBack();
                          }
                        },
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Expanded(
                      child: CustomSaveButton(
                        btnText: 'Edit'.tr,
                        btnColor: AppColor.c5F57FF,
                        onCall: () async {
                          NavigationService.navigateToWithArgs(
                              Routes.editTastingStatusScreen, {
                            "tastingData": detailsDataTasting,
                            "productList": detailsDataProduct
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
