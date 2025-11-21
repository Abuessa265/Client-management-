import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  // final profilePhoto = GetProfileDataRXObj.dataFetcher.value.data!.avatar;
  final profileData = GetProfileDataRXObj.dataFetcher.value.data;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // backgroundColor: AppColor.cFFFFFF,
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.end,
                //   children: [
                //     // SvgPicture.asset(AppIcons.cross),
                //     SvgPicture.asset(AppIcons.edit_two),
                //   ],
                // ),
                ClipOval(
                  child: profileData?.avatar != null &&
                          profileData!.avatar!.isNotEmpty
                      ? Image.network(
                          profileData!.avatar!, // your image path
                          width: 90.w,
                          height: 90.h,
                          fit: BoxFit.fill,
                        )
                      : SvgPicture.asset(AppImages.profile,
                          width: 90.w, height: 90.h),
                ),

                UIHelper.verticalSpace(10.h),
                Text(profileData?.name?.toString() ?? "Gust User".tr,
                    style: TextFontStyle.textStyle18urbanistsW500
                        .copyWith(color: AppColor.c000000)),
                Text(
                  'Sales Person'.tr,
                  style: TextFontStyle.textStyle13PoppinsW400,
                ),
                UIHelper.verticalSpace(10.h),
                InkWell(
                  onTap: () async {
                    bool result = await getProductRxObj.getAllProductList();
                    log('Product list fetched: $result', name: 'MoreScreen');
                    if (result) {
                      NavigationService.navigateTo(Routes.productScreen);
                    }
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.product),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Product'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () async {
                    await GetMainDocsListRXObj.getAllCustomerDocsList();
                    NavigationService.navigateTo(
                        Routes.prospectPersolnalDocScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.docs),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Docs'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () async {
                    await GetAllMapShowRXObj.getAllMapShow();
                    NavigationService.navigateTo(Routes.allMapScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.map),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Map'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () {
                    NavigationService.navigateTo(Routes.tagsProspectScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.tag),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Tags'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () async {
                    await DataImportListRXObj.getDataImportList();
                    NavigationService.navigateTo(Routes.dataImportExportScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.data_import),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Data Import/ Export'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                GestureDetector(
                  onTap: () {
                    NavigationService.navigateTo(Routes.subscriptionScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.subsc),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Subscription'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () async {
                    await getFaqListRXObj.getAllFaqList();
                    NavigationService.navigateTo(Routes.faqScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.faq),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'FAQ'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () async {
                    // await getSupportListRXObj.getAllTagList();
                    NavigationService.navigateTo(Routes.supportScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.support),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Support'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () {
                    NavigationService.navigateTo(Routes.settingScreen);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.setting),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Settings'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Confirm Logout".tr),
                          content: Text("Are you sure you want to log out?".tr),
                          actions: [
                            TextButton(
                              child: Text("Cancel".tr),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            TextButton(
                              child: Text("Log Out".tr),
                              onPressed: () async {
                                bool result = await getLogoutRxObj.logout();
                                if (result) {
                                  NavigationService.navigateToReplacement(
                                      Routes.signinScreen);
                                }

                                // Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: AppColor.cE3E3E3.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(5.r),
                          border: Border.all(color: AppColor.c637381),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: SvgPicture.asset(
                            AppIcons.logout,
                            color: AppColor.c8C8994.withOpacity(0.8),
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        'Log out'.tr,
                        style: TextFontStyle.textStyle13PoppinsW400,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
