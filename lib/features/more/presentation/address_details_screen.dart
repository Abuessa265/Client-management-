import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class AddressDetailsScreen extends StatefulWidget {
  const AddressDetailsScreen({super.key});

  @override
  State<AddressDetailsScreen> createState() => _AddressDetailsScreenState();
}

class _AddressDetailsScreenState extends State<AddressDetailsScreen> {
  double _rating = 4.5; // Added to store rating value

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6, // Number of tabs
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Address Details',
          onCall: () {
            NavigationService.goBack();
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pizzeria Capricciosa',
                  style: TextFontStyle.textStyle20RobotoW500,
                ),
                UIHelper.verticalSpace(10.h),
                Row(
                  children: [
                    Text(
                      '4,3',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c707579),
                    ),
                    RatingBar.builder(
                      initialRating: _rating,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      unratedColor: AppColor.cFFFFFF,
                      itemSize: 20.0,
                      itemBuilder: (context, _) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        setState(() {
                          _rating = rating;
                        });
                      },
                    ),
                    Text(
                      ' (59) ',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c707579),
                    ),
                    const Icon(Icons.info_outline,
                        color: Colors.black54, size: 18),
                    Text(
                      ' . ',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c707579),
                    ),
                    const Icon(Icons.directions_walk,
                        color: Colors.black54, size: 18),
                    Text(
                      ' 2 min',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c707579),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(6.h),
                Row(
                  children: [
                    Text(
                      'Pizzeria . 1-100 kr .',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c707579),
                    ),
                    const Icon(Icons.accessible,
                        color: Colors.black54, size: 18),
                  ],
                ),
                UIHelper.verticalSpace(6.h),
                Row(
                  children: [
                    Text(
                      'Open ',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c34A853),
                    ),
                    Text(
                      '. Closes 21:00',
                      style: TextFontStyle.textStyle16RobotoW500
                          .copyWith(color: AppColor.c707579),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(10.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Image.asset(
                          AppImages.resOne,
                          height: 250.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(10.w),
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: Image.asset(
                            AppImages.resTwo,
                            height: 120.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        UIHelper.verticalSpace(10.h),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: Image.asset(
                            AppImages.resThree,
                            height: 120.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                UIHelper.verticalSpace(10.h),
                // TabBar Section
                TabBar(
                  isScrollable: true,
                  tabs: [
                    Tab(
                      child: Text(
                        'Overview', // Fixed typo: 'Oveview' to 'Overview'
                        style: TextFontStyle.textStyle20RobotoW500
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Menu',
                        style: TextFontStyle.textStyle20RobotoW500
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Reviews',
                        style: TextFontStyle.textStyle20RobotoW500
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Photos',
                        style: TextFontStyle.textStyle20RobotoW500
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Updates',
                        style: TextFontStyle.textStyle20RobotoW500
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'About',
                        style: TextFontStyle.textStyle20RobotoW500
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                  ],
                  labelColor: Colors.blue,
                  unselectedLabelColor: Colors.black54,
                  indicatorColor: Colors.blue,
                  indicatorWeight: 2.0,
                ),
                // Replace Expanded with SizedBox for TabBarView
                SizedBox(
                  height: 200.h, // Set a fixed height for TabBarView
                  child: TabBarView(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16.h),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(AppIcons.iicon),
                                UIHelper.horizontalSpace(16.w),
                                Text(
                                  'House may be incorrect',
                                  style: TextFontStyle.textStyle16RobotoW500
                                      .copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w300,
                                          color: AppColor.cB06000),
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(10.h),
                            Row(
                              children: [
                                SvgPicture.asset(AppIcons.locationblue),
                                UIHelper.horizontalSpace(16.w),
                                Text(
                                  'Lagastigsgatan 65, 287 31\nStromsnasbruk, Sweden',
                                  style: TextFontStyle.textStyle16RobotoW500
                                      .copyWith(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(10.h),
                            Row(
                              children: [
                                SvgPicture.asset(AppIcons.clockblue),
                                UIHelper.horizontalSpace(16.w),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'House ',
                                        style: TextFontStyle
                                            .textStyle16RobotoW500
                                            .copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w300,
                                                color: AppColor.c34A853),
                                      ),
                                      TextSpan(
                                        text: 'may be incorrect',
                                        style: TextFontStyle
                                            .textStyle16RobotoW500
                                            .copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Center(child: Text('Menu Content Here')),
                      const Center(child: Text('Reviews Content Here')),
                      const Center(child: Text('Photos Content Here')),
                      const Center(child: Text('Updates Content Here')),
                      const Center(child: Text('About Content Here')),
                    ],
                  ),
                ),
                // Add extra space at the bottom to ensure scrolling works

                CustomSaveButton(btnText: 'Import from Google')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
