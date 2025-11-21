// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';

import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientMeetingDetailsScreen extends StatefulWidget {
  const ClientMeetingDetailsScreen({
    super.key,
  });
  @override
  State<ClientMeetingDetailsScreen> createState() =>
      _ClientMeetingDetailsScreenState();
}

class _ClientMeetingDetailsScreenState
    extends State<ClientMeetingDetailsScreen> {
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack;
        },
        title: 'Meeting Details'.tr,
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40.r),
              topRight: Radius.circular(40.r),
            ),
          ),
          child: StreamBuilder(
              stream: GetMeetingDetailsClientRXObj.dataFetcher,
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
                final meetingDetails = snapshot.data?.data;
                return Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text('Customer Id $customerId'),
                      // Text('Meeting Id ${widget.meetingId.toString()}'),
                      Text(
                        meetingDetails!.name ?? "No Name".tr,
                        style: TextFontStyle.textStyle16PoppinsW500
                            .copyWith(fontSize: 14.sp),
                      ),
                      UIHelper.verticalSpace(5.h),
                      Row(
                        children: [
                          Text(
                            DateTimeUtils.toUiDate(
                                meetingDetails.date.toString()),
                            style: TextFontStyle.textStyle10PoppinsW400
                                .copyWith(color: AppColor.c848585),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Text(
                            DateTimeUtils.toUiTime(meetingDetails.time!),
                            style: TextFontStyle.textStyle10PoppinsW400
                                .copyWith(color: AppColor.c848585),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(24.h),
                      Text(
                        'Description'.tr,
                        style: TextFontStyle.textStyle16PoppinsW500
                            .copyWith(fontSize: 14.sp),
                      ),
                      UIHelper.verticalSpace(5.h),
                      Text(
                        meetingDetails.description ?? "No description".tr,
                        style: TextFontStyle.textStyle10PoppinsW400
                            .copyWith(color: AppColor.c848585),
                      ),
                      UIHelper.verticalSpace(24.h),
                      Text(
                        'Location'.tr,
                        style: TextFontStyle.textStyle16PoppinsW500
                            .copyWith(fontSize: 14.sp),
                      ),
                      UIHelper.verticalSpace(5.h),
                      Text(
                        meetingDetails.location ?? "No location".tr,
                        style: TextFontStyle.textStyle10PoppinsW400
                            .copyWith(color: AppColor.c848585),
                      ),
                      UIHelper.verticalSpace(24.h),
                      Text(
                        'Reminder'.tr,
                        style: TextFontStyle.textStyle16PoppinsW500
                            .copyWith(fontSize: 14.sp),
                      ),
                      UIHelper.verticalSpace(5.h),
                      Row(
                        children: [
                          Text(
                            meetingDetails.reminderTime.toString(),
                            style: TextFontStyle.textStyle10PoppinsW400
                                .copyWith(color: AppColor.c848585),
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Text('Days before'.tr,
                              style: TextFontStyle.textStyle10PoppinsW400
                                  .copyWith(color: AppColor.c848585))
                        ],
                      ),
                      UIHelper.verticalSpace(24.h),
                      Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: CustomSaveButton(
                              btnText: 'Delete'.tr,
                              btnColor: AppColor.cE52F1D,
                              onCall: () async {
                                if (customerId != null &&
                                    meetingDetails.id != null) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) =>
                                        loadingIndicatorCircle(
                                            context: context),
                                  );

                                  await ClientMeetingDeleteRxObj
                                      .clientMeetingDelete(
                                          meetingDetails.id!, customerId!);

                                  Navigator.of(context, rootNavigator: true)
                                      .pop();
                                  await GetClientMeetingListRXObj
                                      .getAllClientMeetingList(customerId!);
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
                              onCall: () {
                                NavigationService.navigateToWithArgs(
                                    Routes.editMeetingClientScreen, {
                                  'meetingId': meetingDetails.id,
                                  "name": meetingDetails.name ?? 'No Name',
                                  "date": meetingDetails.date.toString(),
                                  "time": meetingDetails.time,
                                  "location":
                                      meetingDetails.location ?? 'No location',
                                  "desc": meetingDetails.description ??
                                      'No description',
                                  "remainder": meetingDetails.reminderTime,
                                });
                              },
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              }),
        ),
      ),
    );
  }
}
