import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class ProspectNareMeScreen extends StatefulWidget {
  const ProspectNareMeScreen({super.key});

  @override
  State<ProspectNareMeScreen> createState() => _ProspectNareMeScreenState();
}

class _ProspectNareMeScreenState extends State<ProspectNareMeScreen> {
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.work, 'label': 'Work'},
    {'icon': Icons.local_gas_station, 'label': 'Gas'},
    {'icon': Icons.restaurant, 'label': 'Restaurants'},
    {'icon': Icons.local_grocery_store, 'label': 'Groceries'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImages.map, // Replace with your image path
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5.r,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        InkWell(
                            onTap: () {
                              NavigationService.navigateTo(
                                  Routes.addressDetailsScreen);
                            },
                            child: SvgPicture.asset(AppImages.maps)),
                        UIHelper.horizontalSpace(8.w),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                                fillColor: AppColor.cFFFFFF,
                                hintText: 'Search',
                                hintStyle: TextFontStyle.textStyle13PoppinsW400,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none),
                          ),
                        ),
                        Icon(Icons.mic, color: AppColor.c000000),
                        UIHelper.horizontalSpace(8.w),
                        CircleAvatar(
                          radius: 20,
                          child: Image.asset(AppImages.profile),
                        ),
                      ],
                    ),
                  ),

                  UIHelper.verticalSpace(12.h),

                  /// Category Buttons
                  SizedBox(
                    height: 40.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) =>
                          UIHelper.horizontalSpace(10.w),
                      itemBuilder: (context, index) {
                        final item = _categories[index];
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Icon(item['icon'],
                                  size: 18, color: Colors.black87),
                              UIHelper.horizontalSpace(8.w),
                              Text(
                                item['label'],
                                style: TextFontStyle
                                    .textStyle14c848585EpoppinsW400
                                    .copyWith(color: AppColor.c000000),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: CustomCancelButton(
                      btnText: 'Go back',
                      onCall: () {
                        NavigationService.goBack;
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
