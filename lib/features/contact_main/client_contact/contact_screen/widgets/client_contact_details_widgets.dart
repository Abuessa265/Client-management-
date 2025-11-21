import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientContactDetailsWidgets extends StatelessWidget {
  const ClientContactDetailsWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: StreamBuilder(
          stream: GetCustomerContactClientDetailsRXObj.dataFetcher,
          builder: (context, snapshot) {
            // Show loading indicator while waiting for data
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
            if (!snapshot.hasData ||
                snapshot.data == null ||
                snapshot.data!.data == null) {
              return Center(
                child: Text('No data available'.tr),
              );
            }

            // Check if nested data is null
            final contactData = snapshot.data?.data?.customer;
            final contactDataTag = snapshot.data?.data?.tag ?? [];

            if (contactData == null) {
              return Center(
                child: Text('No customer data available'.tr),
              );
            }

            return Container(
              height: 490.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColor.cFFFFFF,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpace(30.h),
                      Text('Contact Type'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.contactType ?? 'No Contact Type'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          Image.asset(
                            AppImages.contacts,
                            height: 25.h,
                            width: 25.h,
                          )
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      Divider(),
                      Text('Company Name'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.companyName ?? 'No Company Name'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          SvgPicture.asset(AppIcons.profile)
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      Divider(),
                      Text('Owner Name'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.ownerName ?? 'No Owner Name'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          SvgPicture.asset(AppIcons.profile)
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      Divider(),
                      Text('Address'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.address ?? 'No Address'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          SvgPicture.asset(
                            AppIcons.locationblue,
                            color: AppColor.c000000,
                          )
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      Divider(),
                      Text('Phone Numbers'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.phone ?? 'No Phone Number'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          SvgPicture.asset(AppIcons.phone)
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      Divider(),
                      Text('Email Addresses'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.email ?? 'No Email Address'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          SvgPicture.asset(AppIcons.email)
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      Divider(),
                      Text('Website'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(contactData.website ?? 'No Website'.tr,
                              style: TextFontStyle
                                  .textStyle14nunitoc333333SansW400),
                          SvgPicture.asset(AppIcons.world)
                        ],
                      ),
                      UIHelper.verticalSpace(24.h),
                      Text('Additional Information'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(8.h),
                      Text(
                          contactData.description ??
                              'No Additional Information'.tr,
                          style:
                              TextFontStyle.textStyle14nunitoc333333SansW400),
                      UIHelper.verticalSpace(24.h),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Tag'.tr,
                              style: TextFontStyle.textStyle16PoppinsW500),
                          Row(
                            children: [
                              Text('${contactDataTag.length} '),
                              Text('Tags'.tr),
                            ],
                          )
                        ],
                      ),
                      UIHelper.verticalSpace(8.h),
                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: contactDataTag.length,
                          itemBuilder: (context, index) {
                            final tag = contactDataTag[index];
                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4.r),
                                    color: tag.color != null
                                        ? Color(int.parse(tag.color!
                                            .replaceFirst('#', '0xff')))
                                        : Colors.grey),
                                child: Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Center(
                                      child: Text(tag.name ?? 'No Tag Name'.tr,
                                          style: TextFontStyle
                                              .textStyle14PoppinsW400
                                              .copyWith(
                                                  color: AppColor.cFFFFFF))),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}
