// ignore_for_file: unused_local_variable

import 'package:fast_contacts/fast_contacts.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/constants/colorLog.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/prospect_contact_details.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class Contact {
  final String name;
  final String phone;
  final String sectionLetter;
  // final Uint8List? image;

  Contact({
    required this.name,
    required this.phone,
    required this.sectionLetter,
    // this.image,
  });
}

class ProspectContactScreen extends StatefulWidget {
  const ProspectContactScreen({super.key});

  @override
  State<ProspectContactScreen> createState() => _ProspectContactScreenState();
}

class _ProspectContactScreenState extends State<ProspectContactScreen> {
  List<Contact> filteredContacts = [];
  final TextEditingController _searchController = TextEditingController();
  int? selectedContactIndex;

  @override
  void initState() {
    super.initState();
    filteredContacts = [];
    getContactFromPhone();
  }

  void _filterSearchResults(String query) {
    setState(() {
      if (_searchController.text.isEmpty) {
        getContactFromPhone();
      } else {
        filteredContacts = filteredContacts
            .where((contact) =>
                contact.name.toLowerCase().contains(query.toLowerCase()) ||
                contact.phone.contains(query))
            .toList();
      }
      filteredContacts = filteredContacts
          .where((contact) =>
              contact.name.toLowerCase().contains(query.toLowerCase()) ||
              contact.phone.contains(query))
          .toList();
    });
  }

  // void _toggleContactSelection(int index) {
  //   setState(() {
  //     if (selectedContactIndex == index) {
  //       selectedContactIndex = null;
  //     } else {
  //       selectedContactIndex = index;
  //     }
  //   });
  // }

  Future<void> getContactFromPhone() async {
    bool isPermissionGranted = await Permission.contacts.status.isGranted;

    if (!isPermissionGranted) {
      isPermissionGranted = await Permission.contacts.request().isGranted;
    }

    if (isPermissionGranted) {
      try {
        final contacts = await FastContacts.getAllContacts();

        colorLog("Fetched contacts: ${contacts.toString()}", color: 'green');

        if (contacts.isEmpty) {
          return;
        }

        List<Contact> contactList =
            await Future.wait(contacts.map((fastContact) async {
          String name = fastContact.displayName;
          String phone = fastContact.phones.isNotEmpty
              ? fastContact.phones.first.number
              : 'No number';
          String sectionLetter =
              name.isNotEmpty ? name.substring(0, 1).toUpperCase() : 'N/A';

          final thumbnail = await FastContacts.getContactImage(fastContact.id);

          return Contact(
            name: name,
            phone: phone,
            sectionLetter: sectionLetter,
            // image: thumbnail,
          );
        }).toList());

        contactList.sort(
          (a, b) => a.name.compareTo(b.name),
        );

        setState(() {
          filteredContacts = contactList;
        });
      } catch (e) {
        colorLog("Error fetching contacts: $e", color: 'red');
      }
    } else {
      print("Permission denied");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.primary_color,
        elevation: 0,
        title: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: 10.w), // Adjusted padding for proper spacing
          child: TextField(
            controller: _searchController,
            style: TextStyle(color: Colors.grey),
            decoration: InputDecoration(
              icon: SvgPicture.asset(
                AppIcons.search,
                color: AppColor.cFFFFFF,
              ),
              hintText: 'Search name, number .....',
              hintStyle: TextFontStyle.textStyle20UrbanistW500.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: AppColor.c6B7280,
              ),
              border: InputBorder.none,
            ),
            onChanged: (value) {
              _filterSearchResults(value);
            },
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.close, color: AppColor.cFFFFFF),
            onPressed: () {
              setState(() {
                _searchController.clear();
                filteredContacts = filteredContacts;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  Text(
                    'Contacts',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 24.sp,
                      color: AppColor.c000000,
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    '${filteredContacts.length} contacts saved',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.c000000,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount:
                    filteredContacts.isEmpty ? 0 : filteredContacts.length,
                padding: EdgeInsets.zero,
                separatorBuilder: (context, index) => Divider(
                  endIndent: 17.w,
                  indent: 17.w,
                  height: 1.h,
                  // ignore: deprecated_member_use
                  color: AppColor.cCFD0D5.withOpacity(0.8),
                ),
                itemBuilder: (context, index) {
                  final contact = filteredContacts[index];
                  bool showHeader = index == 0 ||
                      filteredContacts[index - 1].sectionLetter !=
                          contact.sectionLetter;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (showHeader)
                        Padding(
                          padding: EdgeInsets.only(
                              left: 18.w, top: 10.0, bottom: 8.0),
                          child: Text(
                            contact.sectionLetter,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColor.c000000,
                            ),
                          ),
                        ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProspectContactDetails(
                                name: contact.name,
                                phone: contact.phone,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.only(left: 32.w),
                          child: Row(
                            children: [
                              CircleAvatar(
                                  radius: 20.r,
                                  backgroundImage: AssetImage(AppImages.add)),
                              Expanded(
                                child: ListTile(
                                  title: Text(
                                    contact.name,
                                    style: TextFontStyle.textStyle20UrbanistW500
                                        .copyWith(
                                      fontSize: 14.sp,
                                      color: AppColor.c000000,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  subtitle: Text(
                                    contact.phone,
                                    style: TextFontStyle.textStyle20UrbanistW500
                                        .copyWith(
                                      fontSize: 12.sp,
                                      color: AppColor.c000000,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  contentPadding:
                                      const EdgeInsets.fromLTRB(24, 8, 16, 8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Add Touchpoint section appears when contact is selected
                      // if (selectedContactIndex == index)
                      //   Padding(
                      //     padding: EdgeInsets.only(top: 8.h),
                      //     child: Container(
                      //       width: double.infinity,
                      //       padding: EdgeInsets.all(8.r),
                      //       color: AppColor.c2B2E35,
                      //       child: Container(
                      //         padding: EdgeInsets.all(12.r),
                      //         decoration: BoxDecoration(
                      //           color: AppColor.c232D3E,
                      //           borderRadius: BorderRadius.circular(8.r),
                      //         ),
                      //         child: Column(
                      //           children: [
                      //             GestureDetector(
                      //               onTap: () {
                      //                 NavigationService.navigateToWithArgs(
                      //                     Routes.addTouchpntScreen, {
                      //                   "contactslist": filteredContacts[index]
                      //                 });
                      //               },
                      //               child: SvgPicture.asset(
                      //                 AppIcons.plus_icon,
                      //                 height: 20.h,
                      //               ),
                      //             ),
                      //             UIHelper.verticalSpace(6.h),
                      //             Text(
                      //               "Add Touchpnt",
                      //               style: TextFontStyle.textStyle20UrbanistW500
                      //                   .copyWith(fontSize: 14.sp),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
