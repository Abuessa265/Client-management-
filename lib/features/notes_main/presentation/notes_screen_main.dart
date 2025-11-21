import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_searchfield_widget.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

import '../../../../../assets_helper/app_icons.dart';

class NotesScreenMain extends StatefulWidget {
  const NotesScreenMain({super.key});

  @override
  State<NotesScreenMain> createState() => _NotesScreenMainState();
}

class _NotesScreenMainState extends State<NotesScreenMain> {
  bool showButtons = false;
  int? selectedButtonIndex;
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Notes'.tr,
        onCall: () {
          // NavigationService.goBack;
        },
      ),
      body: SizedBox.expand(
        child: Stack(
          // clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.cFFFFFF,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(40.r),
                  topLeft: Radius.circular(40.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomSearchFieldWidget(
                      controller: searchController,
                      hintText: 'Search Notes...'.tr,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.toLowerCase();
                        });
                      },
                    ),
                    // Expanded(child: NotesListMainWidgets())
                    Flexible(
                      child: StreamBuilder(
                        stream: getGetGetNotesListMainRXRXObj.dataFetcher,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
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

                          final allNotesData = snapshot.data!.data ?? [];

                          final filteredNotesData = searchQuery.isEmpty
                              ? allNotesData
                              : allNotesData
                                  .where((item) => (item.name ?? '')
                                      .toLowerCase()
                                      .contains(searchQuery))
                                  .toList();

                          if (filteredNotesData.isEmpty) {
                            return Center(
                              child: Text('No matching data found'.tr),
                            );
                          }

                          return ListView.builder(
                            itemCount: filteredNotesData.length,
                            shrinkWrap: true,
                            primary: false,
                            itemBuilder: (context, index) {
                              var notesMainData = filteredNotesData[index];

                              if (notesMainData.type == 'notes') {
                                return GestureDetector(
                                  onTap: () async {
                                    await GetNoteTextDetailsMainRXObj
                                        .getNoteTextDetails(
                                            notesMainData.id.toString());
                                    NavigationService.navigateTo(
                                        Routes.notesTextDetailsScreenMain);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 5.h, horizontal: 10.w),
                                    child: Container(
                                      height: 56.h,
                                      decoration: BoxDecoration(
                                          color: AppColor.cFFFFFF),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 9.h, horizontal: 12.w),
                                        child: Row(
                                          children: [
                                            Container(
                                              height: 24.h,
                                              width: 22.w,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.r),
                                                  color: AppColor.c5F57FF),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(3.0),
                                                child: SvgPicture.asset(
                                                  AppIcons.task,
                                                  color: AppColor.cFFFFFF,
                                                ),
                                              ),
                                            ),
                                            UIHelper.horizontalSpace(18.w),
                                            Flexible(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    notesMainData.name ??
                                                        "No name",
                                                    style: TextFontStyle
                                                        .textStyle14PoppinsW400,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  Text(
                                                    DateTimeUtils.toUiDate(
                                                        notesMainData.date
                                                                ?.toString() ??
                                                            ""),
                                                    style: TextFontStyle
                                                        .textStyle10PoppinsW400
                                                        .copyWith(
                                                            color: AppColor
                                                                .c838484),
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
                              } else {
                                return GestureDetector(
                                  onTap: () async {
                                    await GetVoiceDetailsMainRXObj
                                        .getVoiceDetailsMain(
                                            notesMainData.id.toString());
                                    NavigationService.navigateTo(
                                        Routes.notesVoiceDetailsScreenMain);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 5.h, horizontal: 10.w),
                                    child: Container(
                                      height: 56.h,
                                      decoration: BoxDecoration(
                                          color: AppColor.cFFFFFF),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 9.h, horizontal: 12.w),
                                        child: Row(
                                          children: [
                                            Container(
                                              height: 24.h,
                                              width: 22.w,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.r),
                                                  color: AppColor.c5F57FF),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(3.0),
                                                child: SvgPicture.asset(
                                                  AppIcons.voice,
                                                  color: AppColor.cFFFFFF,
                                                ),
                                              ),
                                            ),
                                            UIHelper.horizontalSpace(18.w),
                                            Flexible(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    notesMainData.title ??
                                                        "No title",
                                                    style: TextFontStyle
                                                        .textStyle14PoppinsW400,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  Text(
                                                    DateTimeUtils.toUiDate(
                                                        notesMainData.date
                                                                ?.toString() ??
                                                            ""),
                                                    style: TextFontStyle
                                                        .textStyle10PoppinsW400
                                                        .copyWith(
                                                            color: AppColor
                                                                .c838484),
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
                      ),
                    )
                  ],
                ),
              ),
            ),
            if (showButtons)
              Positioned(
                top: 220,
                left: MediaQuery.of(context).size.width / 2 - 190.w,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  decoration: BoxDecoration(
                    color: AppColor.cF4F4F6, // gray background
                    borderRadius:
                        BorderRadius.circular(12), // rounded edges (optional)
                  ),
                  child: Column(
                    children: [
                      buildLoginButton(
                        index: 0,
                        title: "Add Text Note".tr,
                        iconPath: AppIcons.text_icon,
                        onTap: () {
                          NavigationService.navigateTo(
                              Routes.textNoteScreenMain);
                        },
                      ),
                      UIHelper.verticalSpace(10.h),
                      buildLoginButton(
                          index: 1,
                          title: "Add Voice Note".tr,
                          iconPath: AppIcons.voice,
                          onTap: () {
                            NavigationService.navigateTo(
                                Routes.voiceNoteScreenMain);
                          }),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CustomFloatingActionButton(
        showButtons: showButtons,
        onTap: () {
          setState(() {
            showButtons = !showButtons;
          });
        },
        icons: AppImages.add_image,
        removeIcon: AppImages.minus_image,
      ),
    );
  }

  Widget buildLoginButton({
    required String title,
    required int index,
    required VoidCallback onTap,
    required String iconPath,
  }) {
    final bool isSelected = selectedButtonIndex == index;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: EdgeInsets.only(left: 50.w),
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                selectedButtonIndex = index;
              });
              onTap();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isSelected ? AppColor.c5F57FF : AppColor.cFFFFFF,
              minimumSize: Size(300.w, 45.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25.r),
                side: BorderSide(
                  color: isSelected ? AppColor.c5F57FF : AppColor.cDFE1E7,
                  width: 1.5,
                ),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: Text(
                  title,
                  style: TextFontStyle.textStyle14PoppinsW400.copyWith(
                    color: isSelected ? Colors.white : AppColor.c848585,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          top: 5.h,
          child: Container(
            padding: EdgeInsets.all(5.r),
            decoration: BoxDecoration(
              color: isSelected ? AppColor.c5F57FF : AppColor.cFFFFFF,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppColor.c5F57FF : AppColor.cDFE1E7,
                width: 1,
              ),
            ),
            child: SvgPicture.asset(
              iconPath,
              height: 26.h,
              // ignore: deprecated_member_use
              color: isSelected ? Colors.white : AppColor.c848585,
            ),
          ),
        ),
      ],
    );
  }
}
