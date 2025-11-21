import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class TagsProspectScreen extends StatefulWidget {
  const TagsProspectScreen({super.key});

  @override
  State<TagsProspectScreen> createState() => _TagsProspectScreenState();
}

class _TagsProspectScreenState extends State<TagsProspectScreen> {
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    getGetTagListRXObj.getAllTagList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Tags'.tr,
        onCall: () {
          NavigationService.goBack();
        },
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
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  UIHelper.verticalSpace(24.h),
                  SizedBox(
                    height: 40.h,
                    child: TextFormField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.trim().toLowerCase();
                        });
                      },
                      decoration: InputDecoration(
                        fillColor: AppColor.cFFFFFF,
                        hintText: 'Search...'.tr,
                        isDense: true,
                        border: InputBorder.none,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14.r),
                          borderSide: BorderSide(
                            // ignore: deprecated_member_use
                            color: AppColor.c848585.withOpacity(0.2),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14.r),
                          borderSide: BorderSide(
                            // ignore: deprecated_member_use
                            color: AppColor.c848585.withOpacity(0.2),
                          ),
                        ),
                        disabledBorder: InputBorder.none,
                        suffixIcon: Padding(
                          padding: EdgeInsets.all(12.h),
                          child: SvgPicture.asset(AppIcons.search),
                        ),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(20.h),
                  StreamBuilder(
                    stream: getGetTagListRXObj.dataFetcher,
                    builder: (context, snapshot) {
                      final tagList = snapshot.data?.data?.data?.data ?? [];

                      // Filter by search query
                      final filteredTags = tagList.where((tag) {
                        final name = tag.name?.toLowerCase() ?? '';
                        return name.contains(searchQuery);
                      }).toList();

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
                      } else if (snapshot.hasData) {
                        if (filteredTags.isEmpty) {
                          return Padding(
                            padding: EdgeInsets.only(top: 40.h),
                            child: Text(
                              'No tags found'.tr,
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 16.sp,
                              ),
                            ),
                          );
                        }

                        return SizedBox(
                          height: 470.h,
                          child: ListView.builder(
                            itemCount: filteredTags.length,
                            itemBuilder: (context, index) {
                              final tagData = filteredTags[index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 8.0),
                                child: Container(
                                  height: 60.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.r),
                                    border: Border.all(color: AppColor.cD4D4D4),
                                    color: AppColor.cF9F9F9,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          child: Container(
                                            color: tagData.color != null
                                                ? Color(
                                                    int.parse(
                                                        '0xFF${tagData.color!.substring(1)}'),
                                                  )
                                                : AppColor.c5F57FF,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 4),
                                            child: Text(
                                              tagData.name ?? 'No Name',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        // Text(
                                        //   tagData.id != null
                                        //       ? '${tagData.id} (${tagData.id.runtimeType})'
                                        //       : 'No ID',
                                        //   style: TextStyle(
                                        //     color: Colors.black,
                                        //   ),
                                        // ),
                                        GestureDetector(
                                          onTap: () {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: false,
                                              backgroundColor:
                                                  Colors.transparent,
                                              builder: (context) {
                                                return DraggableScrollableSheet(
                                                  initialChildSize: 0.6,
                                                  minChildSize: 0.4,
                                                  maxChildSize: 0.95,
                                                  builder: (_, controller) =>
                                                      Stack(
                                                    children: [
                                                      Positioned(
                                                        bottom: 0,
                                                        child: Container(
                                                          height: 100,
                                                          width: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .width,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColor
                                                                .c5F57FF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(
                                                                      10.r),
                                                              topRight: Radius
                                                                  .circular(
                                                                      10.r),
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    16.h),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceAround,
                                                              children: [
                                                                InkWell(
                                                                  onTap:
                                                                      () async {
                                                                    if (tagData
                                                                            .id !=
                                                                        null) {
                                                                      showDialog(
                                                                        context:
                                                                            context,
                                                                        barrierDismissible:
                                                                            false,
                                                                        builder:
                                                                            (context) =>
                                                                                loadingIndicatorCircle(context: context),
                                                                      );

                                                                      bool
                                                                          deleteSuccess =
                                                                          await getTagDeleteRxObj
                                                                              .deleteTag(
                                                                        tagData
                                                                            .id!,
                                                                      );
                                                                      Navigator.of(
                                                                              // ignore: use_build_context_synchronously
                                                                              context,
                                                                              rootNavigator: true)
                                                                          .pop();

                                                                      if (deleteSuccess) {
                                                                        ToastUtil.showShortToast(
                                                                            'Tag deleted successfully'.tr);
                                                                        Navigator.of(context)
                                                                            .pop();
                                                                        getGetTagListRXObj
                                                                            .getAllTagList();
                                                                        setState(
                                                                            () {});
                                                                      }
                                                                    }
                                                                  },
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      SvgPicture
                                                                          .asset(
                                                                        AppIcons
                                                                            .delete,
                                                                        colorFilter: ColorFilter.mode(
                                                                            AppColor.cFFFFFF,
                                                                            BlendMode.srcIn),
                                                                      ),
                                                                      UIHelper.verticalSpace(
                                                                          10.h),
                                                                      Text(
                                                                        'Delete'
                                                                            .tr,
                                                                        style: TextFontStyle
                                                                            .textStyle10PoppinsW400,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  onTap: () {
                                                                    NavigationService
                                                                        .navigateToWithArgs(
                                                                            Routes.updateTagProspectScreen,
                                                                            {
                                                                          'id':
                                                                              tagData.id,
                                                                          'name':
                                                                              tagData.name,
                                                                          'color':
                                                                              tagData.color
                                                                        });
                                                                  },
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      SvgPicture
                                                                          .asset(
                                                                        AppIcons
                                                                            .edit_1,
                                                                        colorFilter: ColorFilter.mode(
                                                                            AppColor.cFFFFFF,
                                                                            BlendMode.srcIn),
                                                                      ),
                                                                      UIHelper.verticalSpace(
                                                                          10.h),
                                                                      Text(
                                                                        'Update'
                                                                            .tr,
                                                                        style: TextFontStyle
                                                                            .textStyle10PoppinsW400,
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: SvgPicture.asset(
                                              AppIcons.threedot),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CustomFloatingActionButton(
        onTap: () {
          NavigationService.navigateTo(Routes.newTagProspectScreen);
        },
        icons: AppImages.add,
      ),
    );
  }
}
