import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientMeetingListWidgets extends StatefulWidget {
  const ClientMeetingListWidgets({super.key});

  @override
  State<ClientMeetingListWidgets> createState() =>
      _ClientMeetingListWidgetsState();
}

class _ClientMeetingListWidgetsState extends State<ClientMeetingListWidgets> {
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data?.customer?.id;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: GetClientMeetingListRXObj.dataFetcher,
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
            child: Text('No data available'),
          );
        }
        final meetingList = snapshot.data?.data?.meetings;
        if (meetingList == null || meetingList.isEmpty) {
          return Center(
            child: Text('No meeting data available'),
          );
        }

        return ListView.builder(
          itemCount: meetingList.length,
          itemBuilder: (context, index) {
            var meetingData = meetingList[index];
            return GestureDetector(
              onTap: () {
                GetMeetingDetailsClientRXObj.getAllMeetingDetailsClient(
                    meetingData.id.toString(), customerId.toString());
                NavigationService.navigateTo(Routes.clientMeetingDetailsScreen);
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
                            child: SvgPicture.asset(AppIcons.profile),
                          ),
                        ),
                        UIHelper.horizontalSpace(18.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              meetingData.name!,
                              style: TextFontStyle.textStyle14PoppinsW400,
                            ),
                            Text(
                              _formatDate(meetingData.date!.toString()),
                              style: TextFontStyle.textStyle10PoppinsW400
                                  .copyWith(color: AppColor.c838484),
                            )
                          ],
                        ),
                        Spacer(),
                        Text(_formatTime(meetingData.time!))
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

  String _formatDate(String? rawDate) {
    if (rawDate == null || rawDate.isEmpty) return 'N/A';
    try {
      DateTime parsedDate = DateTime.parse(rawDate);
      return DateFormat('MMM d, yyyy').format(parsedDate);
    } catch (e) {
      return rawDate;
    }
  }

  // Add this inside your CustomerActivityListWidgets class
  String _formatTime(String? rawTime) {
    if (rawTime == null || rawTime.isEmpty) return 'N/A';
    try {
      final parsedTime = DateFormat('HH:mm:ss').parse(rawTime);
      return DateFormat('h:mm a').format(parsedTime); // 8:30 PM
    } catch (e) {
      return rawTime;
    }
  }
}
