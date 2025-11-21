// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class TastingListWidgets extends StatefulWidget {
  const TastingListWidgets({super.key});

  @override
  State<TastingListWidgets> createState() => _TastingListWidgetsState();
}

class _TastingListWidgetsState extends State<TastingListWidgets> {
  final customerId = getGetCustomerContactDetailsListRXObj
      .dataFetcher.value.data!.customer!.id;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: GetProspectTastingListRXObj.dataFetcher,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColor.c5F57FF,
            ),
          );
        }
        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData || snapshot.data == null) {
          return Center(
            child: Text('No data available'),
          );
        }
        final tastingList = snapshot.data!.data!.tasting!.length;
        final tastingData = snapshot.data!.data!.tasting;
        if (tastingData == null || tastingData.isEmpty) {
          return Center(
            child: Text('No tasting data available'),
          );
        }

        return ListView.builder(
          itemCount: tastingList,
          itemBuilder: (context, index) {
            var tastingData = snapshot.data!.data!.tasting![index];

            return GestureDetector(
              onTap: () async {
                await GetProspectTastingDetailsRXObj.getAllTastingDetails(
                    tastingData.id, customerId!);
                await NavigationService.navigateTo(Routes.tastingDetailsScreen);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                child: Container(
                  height: 56.h,
                  decoration: BoxDecoration(color: AppColor.cFFFFFF),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 9.h, horizontal: 12.w),
                    child: Row(
                      children: [
                        Container(
                          height: 24.h,
                          width: 22.w,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.r),
                              color: AppColor.c5F57FF),
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: SvgPicture.asset(
                              AppIcons.tasting,
                              color: AppColor.cFFFFFF,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(18.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tastingData.name ?? "No name",
                              style: TextFontStyle.textStyle14PoppinsW400,
                            ),
                            Text(
                              DateTimeUtils.toUiDate(
                                  tastingData.date!.toString()),
                              style: TextFontStyle.textStyle10PoppinsW400
                                  .copyWith(color: AppColor.c838484),
                            ),
                          ],
                        ),
                        Spacer(),
                        Text(DateTimeUtils.toUiTime(tastingData.time!)),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
