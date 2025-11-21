// ignore_for_file: use_build_context_synchronously, unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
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

class NotesTextDetailsScreen extends StatefulWidget {
  const NotesTextDetailsScreen({
    super.key,
  });
  @override
  State<NotesTextDetailsScreen> createState() => _NotesTextDetailsScreenState();
}

class _NotesTextDetailsScreenState extends State<NotesTextDetailsScreen> {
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
        title: 'Note Details'.tr,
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
              stream: GetNoteTextDetailsRXObj.dataFetcher,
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
                final noteTextDetails = snapshot.data?.data;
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
                            noteTextDetails!.name!,
                            style: TextFontStyle.textStyle16PoppinsW500
                                .copyWith(fontSize: 14.sp),
                          ),
                          Text(
                            DateTimeUtils.toUiDate(
                                noteTextDetails.date.toString()),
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
                        noteTextDetails.description!,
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
                                if (customerId != null &&
                                    noteTextDetails.id != null) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) =>
                                        loadingIndicatorCircle(
                                            context: context),
                                  );
                                  await getNoteTextDeleteRxObj.notesTextDelete(
                                      noteTextDetails.id!, customerId!);
                                  Navigator.of(context, rootNavigator: true)
                                      .pop();

                                  await getGetNotesListListRXObj
                                      .getNotesList(customerId!);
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
                                    Routes.editTextNoteScreen, {
                                  'textId': noteTextDetails.id,
                                  'title': noteTextDetails.name,
                                  'date': noteTextDetails.date.toString(),
                                  'description': noteTextDetails.description,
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
