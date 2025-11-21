// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:intl/intl.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_searchfield_widget.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

import '../../../assets_helper/app_icons.dart';

class TastingScreen extends StatefulWidget {
  const TastingScreen({super.key});

  @override
  State<TastingScreen> createState() => _TastingScreenState();
}

class _TastingScreenState extends State<TastingScreen> {
  bool showButtons = false;
  int? selectedButtonIndex;
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(title: 'Tasting'.tr),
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
                      hintText: 'Search Tasting...'.tr,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.toLowerCase();
                        });
                      },
                    ),
                    Flexible(
                      child: StreamBuilder(
                        stream: GetMainTastingListRXObj.dataFetcher,
                        builder: (context, snapshot) {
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

                          final allTastingData =
                              snapshot.data!.data!.tasting ?? [];

                          final filteredTastingData = searchQuery.isEmpty
                              ? allTastingData
                              : allTastingData
                                  .where((item) => (item.name ?? '')
                                      .toLowerCase()
                                      .contains(searchQuery))
                                  .toList();

                          if (filteredTastingData.isEmpty) {
                            return Center(
                              child: Text('No data found'.tr),
                            );
                          }

                          return ListView.builder(
                            itemCount: filteredTastingData.length,
                            itemBuilder: (context, index) {
                              var tastingData = filteredTastingData[index];

                              return GestureDetector(
                                onTap: () async {
                                  await GetMainTastingDetailsRXObj
                                      .getAllTastingDetailsMain(tastingData.id);

                                  await NavigationService.navigateTo(
                                      Routes.tastingDetailsMainScreen);
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 5.h, horizontal: 10.w),
                                  child: Container(
                                    height: 56.h,
                                    decoration:
                                        BoxDecoration(color: AppColor.cFFFFFF),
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
                                                    BorderRadius.circular(4.r),
                                                color: AppColor.c5F57FF),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(3.0),
                                              child: SvgPicture.asset(
                                                AppIcons.tasting,
                                                color: AppColor.cFFFFFF,
                                              ),
                                            ),
                                          ),
                                          UIHelper.horizontalSpace(18.w),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                tastingData.name ?? "No name",
                                                style: TextFontStyle
                                                    .textStyle14PoppinsW400,
                                              ),
                                              Text(
                                                _formatDate(tastingData.date!
                                                    .toString()),
                                                style: TextFontStyle
                                                    .textStyle10PoppinsW400
                                                    .copyWith(
                                                        color:
                                                            AppColor.c838484),
                                              ),
                                            ],
                                          ),
                                          Spacer(),
                                          Text(_formatTime(tastingData.time!)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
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
          NavigationService.navigateTo(Routes.tastingStatusMainScreen);
        },
        icons: AppImages.add_image,
      ),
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
