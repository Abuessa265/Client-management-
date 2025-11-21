import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/features/home/presentation/home_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/more_screen.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/notes_screen_main.dart';
import 'package:thibaudbdx_flutter/features/contact_main/pesentation/content_screen.dart';
import 'package:thibaudbdx_flutter/features/testing_main/presentation/tasting_screen.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// ignore: must_be_immutable

// ignore: must_be_immutable
class BottomNavBar extends StatefulWidget {
  int? pageNum;
  BottomNavBar({super.key, this.pageNum});

  @override
  // ignore: library_private_types_in_public_api
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    ContentScreen(),
    // NotesScreen(),
    NotesScreenMain(),
    TastingScreen(),
    MoreScreen(),
  ];

  Future<bool> _onWillPop() async {
    if (_currentIndex != 0) {
      // If not on Home, go to Home tab
      setState(() {
        _currentIndex = 0;
      });
      return false; // Prevent default back action
    } else {
      // If already on Home, optionally show exit dialog
      return await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("Exit App".tr),
              content: Text("Do you really want to exit?".tr),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text("No".tr),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text("Yes".tr),
                ),
              ],
            ),
          ) ??
          false;
    }
  }

  void onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
      getGetGetNotesListMainRXRXObj.getNotesMainList();
      getProductRxObj.getAllProductList();
      GetProfileDataRXObj.getProductDetails();
      GetMainTastingListRXObj.getAllMainTastingList();
    });
  }

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.pageNum ?? 0; // Use the pageNum or default to 0
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: screens[_currentIndex],
        bottomNavigationBar: SafeArea(
          child: SizedBox(
            height: kBottomNavigationBarHeight + 27,
            child: Theme(
              data: Theme.of(context).copyWith(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                hoverColor: Colors.transparent,
              ),
              child: BottomNavigationBar(
                enableFeedback: false,
                currentIndex: _currentIndex,
                onTap: onItemTapped,
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppColor.cFFFFFF,
                selectedItemColor: AppColor.c4A90E2,
                unselectedItemColor: Colors.grey,
                selectedLabelStyle: TextFontStyle.textStyle10PoppinsW400,
                unselectedLabelStyle: TextFontStyle.textStyle10PoppinsW400,
                items: [
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/icons/home-2.svg',
                      width: 24.0,
                      height: 24.0,
                      // ignore: deprecated_member_use
                      color:
                          _currentIndex == 0 ? AppColor.c4A90E2 : Colors.grey,
                    ),
                    label: 'Home'.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      // 'assets/icons/profile-2user.svg',
                      AppIcons.contact,
                      width: 24.0,
                      height: 24.0,
                      // ignore: deprecated_member_use
                      color:
                          _currentIndex == 1 ? AppColor.c4A90E2 : Colors.grey,
                    ),
                    label: 'Contact'.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/icons/note.svg',
                      width: 24.0,
                      height: 24.0,
                      // ignore: deprecated_member_use
                      color:
                          _currentIndex == 2 ? AppColor.c4A90E2 : Colors.grey,
                    ),
                    label: 'Notes'.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/icons/edit.svg',
                      width: 24.0,
                      height: 24.0,
                      // ignore: deprecated_member_use
                      color:
                          _currentIndex == 3 ? AppColor.c4A90E2 : Colors.grey,
                    ),
                    label: 'Tasting'.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/icons/menu.svg',
                      width: 24.0,
                      height: 24.0,
                      // ignore: deprecated_member_use
                      color:
                          _currentIndex == 4 ? AppColor.c4A90E2 : Colors.grey,
                    ),
                    label: 'More'.tr,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
