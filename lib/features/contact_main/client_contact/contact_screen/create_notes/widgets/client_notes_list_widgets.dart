// ignore_for_file: deprecated_member_use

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

class ClientNotesListWidgets extends StatefulWidget {
  const ClientNotesListWidgets({super.key});

  @override
  State<ClientNotesListWidgets> createState() => _ClientNotesListWidgetsState();
}

class _ClientNotesListWidgetsState extends State<ClientNotesListWidgets> {
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: GetClientNotesListListRXObj.dataFetcher,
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
        final notesList = snapshot.data?.data?.length;
        final notesData = snapshot.data?.data;
        if (notesData == null || notesData.isEmpty) {
          return Center(
            child: Text('No notes data available'),
          );
        }

        return ListView.builder(
          itemCount: notesList,
          itemBuilder: (context, index) {
            var notesData = snapshot.data!.data![index];
            if (notesData.type == 'notes') {
              return GestureDetector(
                onTap: () {
                  GetNoteTextDetailsClientRXObj.getNoteTextDetailsClient(
                      notesData.id!.toString(), customerId!.toString());
                  NavigationService.navigateTo(
                      Routes.clientNotesTextDetailsScreen);
                },
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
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
                                AppIcons.task,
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
                                notesData.name ?? "No name",
                                style: TextFontStyle.textStyle14PoppinsW400,
                              ),
                              Text(
                                _formatDate(notesData.date!.toString()),
                                style: TextFontStyle.textStyle10PoppinsW400
                                    .copyWith(color: AppColor.c838484),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return GestureDetector(
                onTap: () async {
                  await GetVoiceDetailsClientRXObj.getVoiceDetailsClient(
                      notesData.id.toString(), customerId.toString());
                  NavigationService.navigateTo(
                      Routes.clientNotesVoiceDetailsScreen);
                },
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                  child: Container(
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
                                AppIcons.voice,
                                color: AppColor.cFFFFFF,
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(18.w),
                          Flexible(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notesData.title ?? "No title",
                                  style: TextFontStyle.textStyle14PoppinsW400,
                                ),
                                Text(
                                  _formatDate(notesData.date?.toString()),
                                  style: TextFontStyle.textStyle10PoppinsW400
                                      .copyWith(color: AppColor.c838484),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }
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
}
