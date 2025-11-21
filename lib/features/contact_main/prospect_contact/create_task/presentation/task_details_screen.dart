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

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({
    super.key,
  });
  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  final customerId = getGetCustomerContactDetailsListRXObj
      .dataFetcher.value.data!.customer!.id;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack;
        },
        title: 'Task Details'.tr,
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
              stream: GetTaskDetailsRXObj.dataFetcher,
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
                    child: Text('No data available'.tr),
                  );
                }
                final taskDetails = snapshot.data?.data;
                return Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            taskDetails!.name ?? "No mame".tr,
                            style: TextFontStyle.textStyle16PoppinsW500
                                .copyWith(fontSize: 14.sp),
                          ),
                          Row(
                            children: [
                              Text(
                                DateTimeUtils.toUiDate(
                                    taskDetails.date.toString()),
                                style: TextFontStyle.textStyle10PoppinsW400
                                    .copyWith(color: AppColor.c848585),
                              ),
                              UIHelper.horizontalSpace(10.w),
                              Text(
                                DateTimeUtils.toUiTime(
                                    taskDetails.time.toString()),
                                style: TextFontStyle.textStyle10PoppinsW400
                                    .copyWith(color: AppColor.c848585),
                              ),
                            ],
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
                        taskDetails.description!,
                        style: TextFontStyle.textStyle10PoppinsW400
                            .copyWith(color: AppColor.c848585),
                      ),
                      // Text("Customer Id:$customerId"),
                      // Text("Meeting Id : ${widget.taskId.toString()}"),
                      Spacer(),

                      Row(
                        children: [
                          Expanded(
                            child: CustomSaveButton(
                              btnText: 'Delete'.tr,
                              btnColor: AppColor.cE52F1D,
                              onCall: () async {
                                // ignore: unnecessary_null_comparison
                                if (customerId != null &&
                                    taskDetails.id != null) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) =>
                                        loadingIndicatorCircle(
                                            context: context),
                                  );

                                  await getTaskDeleteRxObj.taskDelete(
                                      taskDetails.id!, customerId!);
                                  Navigator.of(context, rootNavigator: true)
                                      .pop();
                                  await getGetTaskListRXObj
                                      .getAllTaskList(customerId!);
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
                                    Routes.editTaskScreen, {
                                  'taskId': taskDetails.id,
                                  'taskName': taskDetails.name,
                                  'taskDescription': taskDetails.description,
                                  'taskDate': taskDetails.date.toString(),
                                  'taskTime': taskDetails.time.toString(),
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
