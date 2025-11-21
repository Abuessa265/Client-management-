// ignore_for_file: unused_local_variable, avoid_print, deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_appbar_one.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/widgets/client_notes_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/presentation/client_tasting_status_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/widget/client_tasting_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/widgets/client_activity_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/widgets/client_contact_details_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/widgets/client_meeting_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/presentation/create_meeting_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/presentation/client_create_task_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/widgets/client_task_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/widgets/client_docs_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/sales/widgets/client_sales_list_widgets.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/presentation/update_contact_client_screen.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';
import 'package:file_picker/file_picker.dart';

class CCustomersDetails extends StatefulWidget {
  const CCustomersDetails({super.key});

  @override
  State<CCustomersDetails> createState() => _CCustomersDetailsState();
}

class _CCustomersDetailsState extends State<CCustomersDetails>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0; // No tab selected initially
  int selectedActivityTabIndex = -1; // Default to Meeting
  late TabController _tabController;
  bool containerShow = true;
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;
  bool isActivityTabClicked = false; // <-- new flag
  List<File> selectedFiles = []; // Change type to List<File>
  int? selectedButtonIndex;

  Future<void> pickFiles(Function setModalState) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: true,
      );

      if (result != null) {
        setModalState(() {
          selectedFiles = result.paths.map((path) => File(path!)).toList();
        });
      }
    } catch (e) {
      print("Error picking files: $e");
    }
  }

  String formatFileSize(int bytes) {
    if (bytes <= 0) return "0 KB";
    final kb = bytes / 1024;
    if (kb < 1024) {
      return "${kb.toStringAsFixed(2)} KB";
    } else {
      return "${(kb / 1024).toStringAsFixed(2)} MB";
    }
  }

  final List<String> tabs = [
    'Contact'.tr,
    'Activity'.tr,
    'Docs'.tr,
    'Sales'.tr
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this, initialIndex: 0);

    _tabController.addListener(() {
      if (_tabController.index != 4) {
        setState(() {
          selectedActivityTabIndex = _tabController.index;
          isActivityTabClicked = true; // mark tab clicked
        });
      } else {
        // Edit tab
        NavigationService.navigateTo(Routes.updateContactClientScreen);
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //       builder: (context) => const UpdateContactClientScreen()),
        // );
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _getInitials(String name) {
    final words = name.trim().split(RegExp(r'\s+'));
    if (words.length == 1) return words[0][0].toUpperCase();
    return words.take(2).map((word) => word[0].toUpperCase()).join();
  }

  void handleFloatingButtonTap() {
    switch (selectedActivityTabIndex) {
      case 0:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const CreateMeetingClientScreen()));
        break;
      case 1:
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const ClientCreateTaskScreen()));
        break;
      // case 2:
      //   Navigator.push(context,
      //       MaterialPageRoute(builder: (_) => const CreateVoiceNotesScreen()));
      //   break;
      case 2:
        // Navigator.push(context,
        //     MaterialPageRoute(builder: (_) => const ClientNotesScreen()));
        // break;
        showDialog(
          context: context,
          barrierDismissible: false, // We handle dismiss manually
          builder: (BuildContext context) {
            return GestureDetector(
              onTap: () {
                Navigator.of(context).pop(); // Tap anywhere outside content
              },
              child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Center(
                  child: GestureDetector(
                    onTap: () {}, // Prevent tap on dialog content from closing
                    child: Container(
                      width: 300.w,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 20.h),
                      decoration: BoxDecoration(
                        color: AppColor.cF4F4F6,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          buildLoginButton(
                            index: 0,
                            title: "Add Text Note".tr,
                            iconPath: AppIcons.text_icon,
                            onTap: () {
                              Navigator.pop(context);
                              NavigationService.navigateTo(
                                  Routes.clientTextNoteScreen);
                            },
                          ),
                          UIHelper.verticalSpace(10.h),
                          buildLoginButton(
                            index: 1,
                            title: "Add Voice Note".tr,
                            iconPath: AppIcons.voice,
                            onTap: () {
                              Navigator.pop(context);
                              NavigationService.navigateTo(
                                  Routes.clientVoiceNoteScreen);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );

      case 3:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const ClientTastingStatusScreen()));
        break;
      case 4:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const UpdateContactClientScreen()));

        // NavigationService.navigateTo(Routes.updateContactScreen);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFF,
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              children: [
                SizedBox(
                  height: 200.h,
                  child: CustomAppbarOne(
                    title: 'Details'.tr,
                    onCall: () {
                      NavigationService.goBack;
                    },
                  ),
                ),
                UIHelper.verticalSpace(120.h),
                if (!isActivityTabClicked && containerShow)
                  ClientContactDetailsWidgets(),
                if (selectedIndex == 0 && isActivityTabClicked)
                  SizedBox(
                    height: 450.h,
                    child: TabBarView(
                      controller: _tabController,
                      children: List.generate(5, (index) {
                        if (index == 0) {
                          return ClientMeetingListWidgets();
                        }
                        if (index == 1) {
                          return ClientTaskListWidgets();
                        }
                        if (index == 2) {
                          return ClientNotesListWidgets();
                        }
                        if (index == 3) {
                          return ClientTastingListWidgets();
                        }
                        return Center(
                          child: Text('Click Below + icon for edit'),
                        );

                        // return Center(child: Text("Page ${index + 1}"));
                      }),
                    ),
                  ),
                if (selectedIndex == 1) ...[
                  ClientActivityListWidgets(),
                ],
                if (selectedIndex == 2) ...[
                  ClientDocsListWidgets(),
                ],
                if (selectedIndex == 3) ...[ClientSalesListWidgets()],
              ],
            ),
            Positioned(
              top: 160.h,
              left: 12.w,
              right: 12.w,
              child: StreamBuilder(
                  stream: GetCustomerContactClientDetailsRXObj.dataFetcher,
                  builder: (context, snapshot) {
                    final contactData = snapshot.data!.data!;
                    if (snapshot.connectionState == ConnectionState.waiting ||
                        snapshot.data == null) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColor.c5F57FF,
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text('Error: ${snapshot.error}'),
                      );
                    }
                    return Container(
                      //height: 209.h,
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: AppColor.cFFFFFF,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(16.r),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 40.h,
                                  width: 40.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColor.cFEF5D3,
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getInitials(
                                          contactData.customer!.companyName ??
                                              "NO Company name"),
                                      style:
                                          TextFontStyle.textStyle20RobotoW500,
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              contactData
                                                      .customer!.companyName ??
                                                  "No Company Name",
                                              style: TextFontStyle
                                                  .textStyle16RobotoW500,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                          ),
                                          UIHelper.horizontalSpace(14.w),
                                          Container(
                                            height: 20.h,
                                            width: 65.h,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(13.r),
                                              color: Colors.blue,
                                            ),
                                            child: Center(
                                              child: Text('client'.tr,
                                                  style: TextFontStyle
                                                      .textStyle10PoppinsW400
                                                      .copyWith(
                                                          color: Colors.white)),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        contactData.customer!.ownerName ??
                                            "No Owner Name",
                                        style: TextFontStyle
                                            .textStyle10PoppinsW400
                                            .copyWith(color: AppColor.c838484),
                                      ),
                                    ],
                                  ),
                                ),
                                // const Spacer(),
                                SvgPicture.asset(AppIcons.threedot),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(tabs.length, (index) {
                              final isSelected = index == selectedIndex;
                              return ElevatedButton(
                                onPressed: () async {
                                  setState(() {
                                    selectedIndex = index;
                                    // selectedActivityTabIndex = index;
                                    if (index == 0) {
                                      containerShow = true;
                                    } else {
                                      containerShow = false;
                                    }
                                  });

                                  if (contactData.customer?.id != null) {
                                    await GetClientActivityRXObj
                                        .getAllClientActivity(
                                            contactData.customer!.id!);
                                    await GetClientDocsListRXObj
                                        .getAllClientDocsList(
                                            contactData.customer!.id!);

                                    await GetDataImportDetailsSalesRXObj
                                        .getDataImportDetailsSales(
                                            contactData.customer!.id!);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: isSelected
                                      ? AppColor.c5F57FF
                                      : AppColor.cFFFFFF,
                                  foregroundColor: isSelected
                                      ? Colors.white
                                      : AppColor.c838484,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(19),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                ),
                                child: Text(
                                  tabs[index],
                                  style: TextFontStyle
                                      .textStyle14c848585EpoppinsW400
                                      .copyWith(
                                          color: isSelected
                                              ? Colors.white
                                              : AppColor.c838484,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 11.sp),
                                ),
                              );
                            }),
                          ),
                          UIHelper.verticalSpace(10.h),
                          if (selectedIndex == 0)
                            TabBar(
                              controller: _tabController,
                              onTap: (index) async {
                                setState(() {
                                  selectedActivityTabIndex = index;
                                  isActivityTabClicked = true;
                                });
                                if (contactData.customer?.id != null) {
                                  await GetClientMeetingListRXObj
                                      .getAllClientMeetingList(
                                          contactData.customer!.id!);

                                  await GetClientTaskListRXObj
                                      .getClientAllTaskList(
                                          contactData.customer!.id!);

                                  await GetClientNotesListListRXObj
                                      .getClientNotesList(
                                          contactData.customer!.id!);
                                  await GetClientTastingListRXObj
                                      .getAllClientTastingList(
                                          contactData.customer!.id!);
                                }
                                await getProductRxObj.getAllProductList();
                              },
                              labelPadding: EdgeInsets.only(bottom: 4),
                              indicatorColor: Colors.transparent,
                              tabs: List.generate(5, (index) {
                                final icons = [
                                  AppIcons.meeting,
                                  AppIcons.task,
                                  AppIcons.voice,
                                  AppIcons.tasting,
                                  AppIcons.edit_1
                                ];
                                final labels = [
                                  'Meetings'.tr,
                                  'Tasks'.tr,
                                  'Notes'.tr,
                                  'Tastings'.tr,
                                  'Edit'.tr
                                ];
                                final isTabSelected =
                                    selectedActivityTabIndex == index;
                                final color = isTabSelected
                                    ? AppColor.c5F57FF
                                    : AppColor.c838484;
                                return Tab(
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(icons[index],
                                          color: color),
                                      UIHelper.verticalSpace(4),
                                      Text(
                                        labels[index],
                                        style: TextFontStyle
                                            .textStyle10PoppinsW400
                                            .copyWith(
                                                fontSize: 9.sp,
                                                color: isTabSelected
                                                    ? AppColor.c5F57FF
                                                    : AppColor.c838484),
                                      )
                                    ],
                                  ),
                                );
                              }),
                            ),
                        ],
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: selectedIndex == 0
          ? FloatingActionButtonLocation.centerDocked
          : selectedIndex == 2
              ? FloatingActionButtonLocation.centerDocked
              : selectedIndex == 3
                  ? FloatingActionButtonLocation.centerDocked
                  : null,
      floatingActionButton: selectedIndex == 0 && selectedActivityTabIndex != -1
          ? CustomFloatingActionButton(
              onTap: handleFloatingButtonTap,
              showButtons: true,
              icons: AppImages.cross,
            )
          : selectedIndex == 2
              ? CustomFloatingActionButton(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: false,
                      backgroundColor: Colors.transparent,
                      builder: (context) {
                        return StatefulBuilder(
                            builder: (context, setModelState) {
                          return DraggableScrollableSheet(
                            initialChildSize: 0.6,
                            minChildSize: 0.4,
                            maxChildSize: 0.95,
                            builder: (_, controller) => Stack(children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(10.r)),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Flexible(
                                        child: ListView.builder(
                                          controller: controller,
                                          itemCount: selectedFiles.length,
                                          itemBuilder: (_, index) {
                                            final file = selectedFiles[index];
                                            return ListTile(
                                                leading: Icon(Icons.check_box,
                                                    color: Colors.green),
                                                title: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(file.path
                                                        .split('/')
                                                        .last),
                                                    Text(formatFileSize(
                                                      file.lengthSync(),
                                                    )),
                                                  ],
                                                ));
                                          },
                                        ),
                                      ),
                                      UIHelper.verticalSpace(20.h)
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                child: Container(
                                  height: 100,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color: AppColor.c5F57FF,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10.r),
                                      topRight: Radius.circular(10.r),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            NavigationService.goBack();
                                          },
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                AppIcons.delete,
                                                colorFilter: ColorFilter.mode(
                                                    AppColor.cFFFFFF,
                                                    BlendMode.srcIn),
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              Text(
                                                'Cancel'.tr,
                                                style: TextFontStyle
                                                    .textStyle10PoppinsW400,
                                              )
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () async {
                                            await pickFiles(setModelState);
                                          },
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                AppIcons.upload,
                                                colorFilter: ColorFilter.mode(
                                                    AppColor.cFFFFFF,
                                                    BlendMode.srcIn),
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              Text(
                                                'Upload'.tr,
                                                style: TextFontStyle
                                                    .textStyle10PoppinsW400,
                                              )
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () async {
                                            if (customerId != null) {
                                              await ClientDocsCreateRxObj
                                                  .clientDocCreate(
                                                      customer_id:
                                                          customerId.toString(),
                                                      file: selectedFiles);

                                              await GetClientDocsListRXObj
                                                  .getAllClientDocsList(
                                                      customerId!);
                                            }
                                          },
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                AppImages.save,
                                                height: 25.h,
                                                width: 25.w,
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              Text(
                                                'Save'.tr,
                                                style: TextFontStyle
                                                    .textStyle10PoppinsW400,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            ]),
                          );
                        });
                      },
                    );
                  },
                  icons: AppImages.link,
                )
              : selectedIndex == 3
                  ? CustomFloatingActionButton(
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.clientCustomerInvoiceScreen);
                      },
                      icons: AppImages.add_image,
                    )
                  : null,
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
              color: isSelected ? Colors.white : AppColor.c848585,
            ),
          ),
        ),
      ],
    );
  }
}
