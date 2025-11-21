import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_floating_action_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_text_from_field.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ProspectScreen extends StatefulWidget {
  const ProspectScreen({super.key});

  @override
  State<ProspectScreen> createState() => _ProspectScreenState();
}

class _ProspectScreenState extends State<ProspectScreen> {
  bool showButtons = false;
  int? selectedButtonIndex;
  bool isMapIcon = true;
  bool showMapImage = false;
  bool noDataShow = true;
  bool dataShow = false;

  @override
  void initState() {
    super.initState();
    getGetCustomerContactListRXObj.getAllCustomerList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SizedBox.expand(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 13.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: Row(
                        children: [
                          Flexible(
                            child: SizedBox(
                              height: 45.h,
                              width: double.infinity,
                              child: CustomTextFormField(
                                hintText: 'Search',
                                suffixIcon: Icon(
                                  Icons.search,
                                  color: AppColor.c7B7B7B,
                                ),
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(8.h),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isMapIcon = !isMapIcon;
                                showMapImage = !showMapImage;
                              });
                            },
                            child: isMapIcon
                                ? SvgPicture.asset(
                                    AppImages.maps,
                                    height: 42.h,
                                    width: 42.w,
                                    fit: BoxFit.cover,
                                  )
                                : Image.asset(
                                    'assets/icons/IconTabs.png',
                                    height: 42.h,
                                    width: 42.w,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ],
                      ),
                    ),

                    UIHelper.verticalSpace(13.h),

                    if (showMapImage)
                      Container(
                        width: 386.w,
                        height: 437.h,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/icons/googleMaps.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                    UIHelper.verticalSpace(10.h),

                    /// Show Placeholder if no data found
                    if (noDataShow)
                      Padding(
                        padding: EdgeInsets.all(24.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Center(
                              child: Image.asset(AppImages.fileImage),
                            ),
                            Text(
                              'You don\'t have any prospect.\n Add prospect',
                              style:
                                  TextFontStyle.textStyle16RobotoW500.copyWith(
                                color: AppColor.c707579.withValues(alpha: 0.7),
                              ),
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                      ),

                    // Customer List from Stream
                    StreamBuilder(
                      stream: getGetCustomerContactListRXObj.dataFetcher,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: AppColor.c5F57FF,
                            ),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text('Error: ${snapshot.error}'),
                          );
                        } else if (!snapshot.hasData ||
                            snapshot.data?.data?.customers == null ||
                            snapshot.data!.data!.customers!.isEmpty) {
                          // If no data found
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (mounted) {
                              setState(() {
                                noDataShow = true;
                                dataShow = false;
                              });
                            }
                          });
                          return SizedBox.shrink();
                        }

                        // If data exists
                        final customers = snapshot.data!.data!.customers!;
                        WidgetsBinding.instance.addPostFrameCallback(
                          (_) {
                            if (mounted) {
                              setState(() {
                                noDataShow = false;
                                dataShow = true;
                              });
                            }
                          },
                        );

                        return ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(horizontal: 11.w),
                          itemCount: customers.length,
                          itemBuilder: (context, index) {
                            final data = customers[index];

                            return Container(
                              height: 82.h,
                              decoration: BoxDecoration(
                                color: AppColor.cFFFFFF,
                              ),
                              child: InkWell(
                                onTap: () async {
                                  if (data.id != null) {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) =>
                                          loadingIndicatorCircle(
                                              context: context),
                                    );

                                    bool getCustomerSuccess =
                                        await getGetCustomerContactDetailsListRXObj
                                            .getAllCustomerDetails(data.id!);

                                    Navigator.of(context, rootNavigator: true)
                                        .pop();

                                    if (getCustomerSuccess) {
                                      ToastUtil.showShortToast(
                                          'Customer details show successfully');
                                      NavigationService.navigateTo(
                                          Routes.pCustomersDetails);
                                    }
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data.companyName ??
                                                'No Company Name',
                                            style: TextFontStyle
                                                .textStyle16c1B1B1DEinterW600,
                                          ),
                                          UIHelper.verticalSpace(4.h),
                                          Text(
                                            data.ownerName ?? 'Unknown',
                                            style: TextFontStyle
                                                .headline11c848585poppinsw400,
                                          ),
                                          UIHelper.verticalSpace(4.h),
                                          Container(
                                            height: 20.h,
                                            width: 65.w,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(13.r),
                                              color: Colors.green,
                                            ),
                                            child: Center(
                                              child: Text(
                                                'prospect',
                                                style: TextFontStyle
                                                    .textStyle10PoppinsW400
                                                    .copyWith(
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Icon(Icons.arrow_forward_ios_rounded,
                                          size: 20.h),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) =>
                              UIHelper.verticalSpace(10.h),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            if (showButtons)
              Positioned(
                bottom: 150,
                left: MediaQuery.of(context).size.width / 2 - 175.w,
                child: Column(
                  children: [
                    buildLoginButton(
                      index: 0,
                      title: "Add a Contact",
                      iconPath: AppImages.addProfile,
                      onTap: () {
                        setState(() {
                          dataShow = true;
                        });

                        NavigationService.navigateTo(Routes.addContactScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 4,
                      title: "Scan a Business Card",
                      iconPath: AppImages.scanner,
                      onTap: () {
                        NavigationService.navigateTo(Routes.scannerScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 1,
                      title: "Import from CSV",
                      iconPath: AppImages.folder,
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.importFromCsvScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 2,
                      title: "Import from Contacts",
                      iconPath: AppImages.folder,
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.prospectContactScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 3,
                      title: "Import from Google",
                      iconPath: AppImages.reped,
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.prospectNareMeScreen);
                      },
                    ),
                  ],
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
            noDataShow = false;
          });
        },
        icons: AppImages.add,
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
            child: Image.asset(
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
