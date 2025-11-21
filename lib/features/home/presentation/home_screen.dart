// ignore_for_file: unnecessary_null_comparison, prefer_interpolation_to_compose_strings, duplicate_ignore

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_text_from_field.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/features/home/widget/custom_metting_continer.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    getupcomingdatea();
  }

  final _nameController = TextEditingController();
  // Counts
  final int initialMeetingCount = 2;
  late int fullMeetingCount = 0;

  final int initialTaskCount = 2;
  late int fullTaskCount = 0;

  final int initialTastingCount = 2;
  late int fullTastingCount = 0;
  // Toggle variables
  bool showAllMeetings = false;
  bool showAllTasks = false;
  bool showAllTastings = false;
  bool showButtons = false;
  int? selectedButtonIndex;
  String searchQuery = '';

  // void getupcomingdatea() async {
  //   await getGetMeetingUpcommingListRXObj.getMeetingUpcommingList();
  //   await getGetTaskUpcommingListRXObj.getTaskUpcommingList();
  //   await getGetTastingUpcommingListRXObj.getTastingUpcommingList();
  //   await GetProfileDataRXObj.getProductDetails();
  //   await getGetCustomerContactListRXObj.getAllCustomerList();

  //   fullMeetingCount =
  //       getGetMeetingUpcommingListRXObj.dataFetcher.value.data!.length;
  //   fullTaskCount = getGetTaskUpcommingListRXObj.dataFetcher.value.data!.length;
  //   fullTastingCount =
  //       getGetTastingUpcommingListRXObj.dataFetcher.value.data!.length;
  // }
  Future<void> getupcomingdatea() async {
    // You can run them sequentially as you had, or in parallel with Future.wait:
    await Future.wait([
      getGetMeetingUpcommingListRXObj.getMeetingUpcommingList(),
      getGetTaskUpcommingListRXObj.getTaskUpcommingList(),
      getGetTastingUpcommingListRXObj.getTastingUpcommingList(),
      GetProfileDataRXObj.getProductDetails(),
      getGetCustomerContactListRXObj.getAllCustomerList(),
    ]);

    // ✅ update counts and trigger rebuild
    setState(() {
      fullMeetingCount =
          getGetMeetingUpcommingListRXObj.dataFetcher.value.data?.length ?? 0;
      fullTaskCount =
          getGetTaskUpcommingListRXObj.dataFetcher.value.data?.length ?? 0;
      fullTastingCount =
          getGetTastingUpcommingListRXObj.dataFetcher.value.data?.length ?? 0;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int visibleMeetingCount =
        showAllMeetings ? fullMeetingCount : initialMeetingCount;
    int visibleTaskCount = showAllTasks ? fullTaskCount : initialTaskCount;
    int visibleTastingCount =
        showAllTastings ? fullTastingCount : initialTastingCount;

    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        toolbarHeight: 190.h,
        flexibleSpace: Container(
          padding: EdgeInsets.only(top: 55.h),
          decoration: BoxDecoration(
            color: AppColor.c464EFF,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12.r),
              bottomRight: Radius.circular(12.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 11.w),
            child: Column(
              children: [
                StreamBuilder(
                    stream: GetProfileDataRXObj.dataFetcher,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data == null) {
                        return Center(child: Text('No data found.'.tr));
                      }
                      final profileData = snapshot.data!.data;
                      return Row(
                        children: [
                          CircleAvatar(
                            radius: 30.r,
                            backgroundColor: Colors.transparent,
                            child:
                                // ClipOval(child: Image.asset(AppImages.profile)),
                                ClipOval(
                              child: Image.network(
                                profileData?.avatar ?? AppImages.profile,
                                height: 50.h,
                                width: 50.w,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return ClipOval(
                                      child: Image.asset(
                                    AppImages.profile,
                                    height: 50.h,
                                    width: 50.w,
                                    fit: BoxFit.fill,
                                  ));
                                },
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(7.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hello'.tr,
                                style: TextFontStyle
                                    .textStyle12c12175EpoppinsW400
                                    .copyWith(color: AppColor.cFFFFFF),
                              ),
                              Text(
                                profileData!.name.toString(),
                                style:
                                    TextFontStyle.textStyle16cFCF9F5poppinsW400,
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                UIHelper.verticalSpace(20.h),
                // CustomTextFormField(
                //   hintText: 'Find your activity here..',
                //   controller: _nameController,
                //   prefixIcon: Icon(
                //     Icons.search,
                //     color: AppColor.c7B7B7B,
                //   ),
                // ),
                CustomTextFormField(
                  hintText: 'Find your activity here..'.tr,
                  controller: _nameController,
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColor.c7B7B7B,
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value.toLowerCase();
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: SizedBox.expand(
        child: Stack(children: [
          Container(
            decoration: BoxDecoration(
              color: AppColor.cFFFFFF,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(40.r),
                topLeft: Radius.circular(40.r),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  UIHelper.verticalSpace(24.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    child: Column(
                      children: [
                        // 🔷 Upcoming Meetings Section
                        sectionHeader(
                          title: 'Upcoming Meetings'.tr + '($fullMeetingCount)',
                          showAll: showAllMeetings,
                          onToggle: () {
                            setState(() {
                              showAllMeetings = !showAllMeetings;
                            });
                          },
                        ),
                        //buildList(visibleMeetingCount, 'Meeting'),

                        StreamBuilder(
                            stream: getGetMeetingUpcommingListRXObj.dataFetcher,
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
                              final meetingList = snapshot.data?.data ?? [];
                              // ✅ Filter by search
                              final filteredMeetings = meetingList.where((m) {
                                final name = m.name?.toLowerCase() ?? '';
                                final date =
                                    m.date?.toString().toLowerCase() ?? '';
                                final time =
                                    m.time?.toString().toLowerCase() ?? '';
                                return name.contains(searchQuery) ||
                                    date.contains(searchQuery) ||
                                    time.contains(searchQuery);
                              }).toList();

                              if (filteredMeetings == null) {
                                return Center(
                                  child: Text('No customer data available'.tr),
                                );
                              }
                              return Column(
                                children: [
                                  UIHelper.verticalSpace(10.h),
                                  ListView.separated(
                                    padding: EdgeInsets.zero,
                                    itemCount: filteredMeetings.length <
                                            visibleMeetingCount
                                        ? filteredMeetings.length
                                        : visibleMeetingCount,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      var meetingView = filteredMeetings[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          if (meetingView.type == 'prospect') {
                                            await GetMeetingDetailsRXObj
                                                .getAllMeetingDetails(
                                                    meetingView.id.toString(),
                                                    meetingView.customerId
                                                        .toString());
                                            await getGetCustomerContactDetailsListRXObj
                                                .getAllCustomerDetails(
                                                    meetingView.customerId!);
                                            await NavigationService.navigateTo(
                                                Routes.meetingDetailsScreen);
                                          } else {
                                            await GetMeetingDetailsClientRXObj
                                                .getAllMeetingDetailsClient(
                                                    meetingView.id.toString(),
                                                    meetingView.customerId
                                                        .toString());
                                            await GetCustomerContactClientDetailsRXObj
                                                .getAllCustomerClientDetails(
                                                    meetingView.customerId!);
                                            NavigationService.navigateTo(Routes
                                                .clientMeetingDetailsScreen);
                                          }
                                        },
                                        child: CustomCardWidget(
                                          title: meetingView.name!,
                                          subtitle1: DateTimeUtils.toUiDate(
                                              meetingView.date.toString()),
                                          subtitle2: DateTimeUtils.toUiTime(
                                              meetingView.time.toString()),
                                          sideColor: Colors.blue,
                                          icon: GestureDetector(
                                            onTap: () {},
                                            child: Icon(Icons.more_vert_sharp),
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        SizedBox(height: 10.h),
                                  ),
                                  UIHelper.verticalSpace(24.h),
                                ],
                              );
                            }),

                        // 🔷 Upcoming Tasks Section
                        sectionHeader(
                          // ignore: prefer_interpolation_to_compose_strings
                          title: 'Upcoming Tasks'.tr + '($fullTaskCount)',
                          showAll: showAllTasks,
                          onToggle: () {
                            setState(() {
                              showAllTasks = !showAllTasks;
                            });
                          },
                        ),

                        //task prtion
                        // buildList(visibleTaskCount, 'Task'),
                        StreamBuilder(
                            stream: getGetTaskUpcommingListRXObj.dataFetcher,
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
                              final taskList = snapshot.data?.data ?? [];

                              // ✅ Filter by search
                              final filteredTasks = taskList.where((t) {
                                final name = t.name?.toLowerCase() ?? '';
                                final date =
                                    t.date?.toString().toLowerCase() ?? '';
                                final time =
                                    t.time?.toString().toLowerCase() ?? '';
                                return name.contains(searchQuery) ||
                                    date.contains(searchQuery) ||
                                    time.contains(searchQuery);
                              }).toList();

                              if (filteredTasks == null) {
                                return Center(
                                  child: Text('No task data available'.tr),
                                );
                              }
                              return Column(
                                children: [
                                  UIHelper.verticalSpace(10.h),
                                  ListView.separated(
                                    padding: EdgeInsets.zero,
                                    itemCount:
                                        filteredTasks.length < visibleTaskCount
                                            ? filteredTasks.length
                                            : visibleTaskCount,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      var taskView = filteredTasks[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          if (taskView.type == 'prospect') {
                                            await getGetCustomerContactDetailsListRXObj
                                                .getAllCustomerDetails(
                                                    taskView.customerId!);

                                            await GetTaskDetailsRXObj
                                                .getAllTaskDetails(
                                                    taskView.id.toString(),
                                                    taskView.customerId
                                                        .toString());
                                            await NavigationService.navigateTo(
                                                Routes.taskDetailsScreen);
                                          } else {
                                            await GetCustomerContactClientDetailsRXObj
                                                .getAllCustomerClientDetails(
                                                    taskView.customerId!);
                                            await GetTaskDetailsClientRXObj
                                                .getAllTaskDetailsClient(
                                                    taskView.id.toString(),
                                                    taskView.customerId
                                                        .toString());
                                            await NavigationService.navigateTo(
                                                Routes.clientTaskDetailsScreen);
                                          }
                                        },
                                        child: CustomCardWidget(
                                          title: taskView.name!,
                                          subtitle1: DateTimeUtils.toUiDate(
                                              taskView.date.toString()),
                                          subtitle2: DateTimeUtils.toUiTime(
                                              taskView.time.toString()),
                                          sideColor: Colors.blue,
                                          icon: GestureDetector(
                                            onTap: () {},
                                            child: Icon(Icons.more_vert_sharp),
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        SizedBox(height: 10.h),
                                  ),
                                  UIHelper.verticalSpace(24.h),
                                ],
                              );
                            }),

                        // 🔷 Upcoming Tastings Section
                        sectionHeader(
                          title: 'Upcoming Tastings'.tr + '($fullTastingCount)',
                          showAll: showAllTastings,
                          onToggle: () {
                            setState(() {
                              showAllTastings = !showAllTastings;
                            });
                          },
                        ),

                        //tasting portion
                        // buildList(visibleTastingCount, 'Tasting'),
                        StreamBuilder(
                            stream: getGetTastingUpcommingListRXObj.dataFetcher,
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

                              final tastingList = snapshot.data?.data ?? [];

                              // ✅ Filter by search
                              final filteredTastings = tastingList.where((t) {
                                final name = t.name?.toLowerCase() ?? '';
                                final date =
                                    t.date?.toString().toLowerCase() ?? '';
                                final time =
                                    t.time?.toString().toLowerCase() ?? '';
                                return name.contains(searchQuery) ||
                                    date.contains(searchQuery) ||
                                    time.contains(searchQuery);
                              }).toList();

                              if (filteredTastings == null) {
                                return Center(
                                  child: Text('No tasting data available'.tr),
                                );
                              }
                              return Column(
                                children: [
                                  UIHelper.verticalSpace(10.h),
                                  ListView.separated(
                                    padding: EdgeInsets.zero,
                                    itemCount: filteredTastings.length <
                                            visibleTastingCount
                                        ? filteredTastings.length
                                        : visibleTastingCount,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      var tastingView = filteredTastings[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          if (tastingView.type == 'prospect') {
                                            await getGetCustomerContactDetailsListRXObj
                                                .getAllCustomerDetails(
                                                    tastingView.customerId!);

                                            await GetProspectTastingDetailsRXObj
                                                .getAllTastingDetails(
                                                    tastingView.id,
                                                    tastingView.customerId!);
                                            await NavigationService.navigateTo(
                                                Routes.tastingDetailsScreen);
                                          } else {
                                            await GetCustomerContactClientDetailsRXObj
                                                .getAllCustomerClientDetails(
                                                    tastingView.customerId!);
                                            await GetClientTastingDetailsRXObj
                                                .getAllClientTastingDetails(
                                                    tastingView.id,
                                                    tastingView.customerId!);
                                            await NavigationService.navigateTo(
                                                Routes
                                                    .clientTastingDetailsScreen);
                                          }
                                        },
                                        child: CustomCardWidget(
                                          title: tastingView.name!,
                                          subtitle1: DateTimeUtils.toUiDate(
                                              tastingView.date.toString()),
                                          subtitle2: DateTimeUtils.toUiTime(
                                              tastingView.time.toString()),
                                          sideColor: Colors.blue,
                                          icon: GestureDetector(
                                            onTap: () {},
                                            child: Icon(Icons.more_vert_sharp),
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        SizedBox(height: 10.h),
                                  ),
                                  UIHelper.verticalSpace(24.h),
                                ],
                              );
                            }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (showButtons)
            Positioned(
              top: 140,
              left: MediaQuery.of(context).size.width / 2 - 190.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: AppColor.cF4F4F6, // gray background
                  borderRadius:
                      BorderRadius.circular(12), // rounded edges (optional)
                ),
                child: Column(
                  children: [
                    buildLoginButton(
                      index: 0,
                      title: "Add Meeting".tr,
                      iconPath: AppIcons.meeting,
                      onTap: () {
                        NavigationService.navigateTo(Routes.addAMeetingScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                        index: 1,
                        title: "Add Task".tr,
                        iconPath: AppIcons.task,
                        onTap: () {
                          NavigationService.navigateTo(Routes.addATaskScreen);
                        }),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                        index: 2,
                        title: "Add Tasting".tr,
                        iconPath: AppIcons.tasting,
                        onTap: () {
                          NavigationService.navigateTo(
                              Routes.addATastingScreen);
                        }),
                  ],
                ),
              ),
            ),
        ]),
      ),

      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CustomFloatingActionButton(
        showButtons: showButtons,
        onTap: () {
          setState(() {
            showButtons = !showButtons;
          });
          CustomerListHomeProspectRXObj.getCustomerListHome();
          CustomerListHomeClientRXObj.getCustomerListClientHome();
        },
        icons: AppImages.add_image,
        removeIcon: AppImages.minus_image,
      ),
    );
  }

  Widget sectionHeader({
    required String title,
    required bool showAll,
    required VoidCallback onToggle,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextFontStyle.textStyle12c12175EpoppinsW400.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          InkWell(
            onTap: onToggle,
            child: Text(
              showAll ? 'View less'.tr : 'View all'.tr,
              style: TextFontStyle.textStyle12c12175EpoppinsW400,
            ),
          ),
        ],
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
