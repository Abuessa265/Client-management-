import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/presentation/client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/inactive/presentation/inactive_screen.dart';

import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/prospect_screen.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ContentScreen extends StatefulWidget {
  const ContentScreen({super.key});
  @override
  // ignore: library_private_types_in_public_api
  _ContentScreenState createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 3, vsync: this); // Set number of tabs
    _tabController.addListener(() {
      if (_tabController.indexIsChanging == false) {
        // Check if Inactive tab is selected
        if (_tabController.index == 2) {
          // Call your API
          GetInactiveListRXObj.getInactiveList();
        }
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFF,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 20.h,
        backgroundColor: AppColor.cF9FAFF,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 11.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9.r),
              border: Border.all(color: AppColor.cDFE1E7, width: 1.w),
              color: AppColor.cFFFFFF,
            ),
            height: 60.h,
            width: 360.w,
            child: TabBar(
              indicatorPadding: EdgeInsets.symmetric(vertical: 4.h),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              controller: _tabController,
              labelColor: Colors.white, // Selected tab text color
              unselectedLabelColor: Colors.black, // Unselected tab text color
              labelStyle: TextFontStyle.textStyle14PoppinsW400,
              unselectedLabelStyle: TextFontStyle.textStyle14PoppinsW400,
              indicator: BoxDecoration(
                color: AppColor.c5F57FF, // Selected tab background
                borderRadius: BorderRadius.circular(8.r),
              ),
              tabs: [
                Tab(child: Text('Prospect')),
                Tab(child: Text('Client')),
                Tab(child: Text('Inactive'.tr)),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ProspectScreen(),
          ClientScreen(),
          InactiveScreen(),
        ],
      ),
    );
  }
}
