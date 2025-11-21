import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_text_from_field.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientScreen extends StatefulWidget {
  const ClientScreen({super.key});

  @override
  State<ClientScreen> createState() => _ClientScreenState();
}

class _ClientScreenState extends State<ClientScreen> {
  bool showButtons = false;
  int? selectedButtonIndex;
  bool isMapIcon = true;
  bool showMapImage = false;
  bool noDataShow = true;
  bool dataShow = false;
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  GoogleMapController? _mapController;
  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    GetCustomerContactClientListRXObj.getAllCustomerClientList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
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
                                hintText: 'Search...'.tr,
                                suffixIcon: Icon(
                                  Icons.search,
                                  color: AppColor.c7B7B7B,
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    searchQuery = value.toLowerCase();
                                  });
                                },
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

                    // if (showMapImage)
                    //   Container(
                    //     width: 386.w,
                    //     height: 437.h,
                    //     decoration: BoxDecoration(
                    //       image: DecorationImage(
                    //         image: AssetImage('assets/icons/googleMaps.png'),
                    //         fit: BoxFit.cover,
                    //       ),
                    //     ),
                    //   ),

                    if (showMapImage)
                      SizedBox(
                        width: 386.w,
                        height: 437.h,
                        child: GoogleMap(
                          initialCameraPosition: const CameraPosition(
                            target: LatLng(23.8103, 90.4125),
                            // target: LatLng(0, 0),
                            zoom: 18,
                          ),
                          markers: markers,
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          gestureRecognizers: <Factory<
                              OneSequenceGestureRecognizer>>{
                            Factory<OneSequenceGestureRecognizer>(
                                () => EagerGestureRecognizer()),
                          },
                          onMapCreated: (controller) async {
                            _mapController = controller;

                            // If you have markers, move camera to include all of them
                            if (markers.isNotEmpty) {
                              double minLat = markers.first.position.latitude;
                              double maxLat = markers.first.position.latitude;
                              double minLng = markers.first.position.longitude;
                              double maxLng = markers.first.position.longitude;

                              // Loop through all markers
                              for (var marker in markers) {
                                if (marker.position.latitude < minLat)
                                  minLat = marker.position.latitude;
                                if (marker.position.latitude > maxLat)
                                  maxLat = marker.position.latitude;
                                if (marker.position.longitude < minLng)
                                  minLng = marker.position.longitude;
                                if (marker.position.longitude > maxLng)
                                  maxLng = marker.position.longitude;
                              }

                              // Calculate bounds
                              LatLng southwest = LatLng(minLat, minLng);
                              LatLng northeast = LatLng(maxLat, maxLng);

                              // Move camera
                              _mapController!.animateCamera(
                                CameraUpdate.newLatLngBounds(
                                  LatLngBounds(
                                      southwest: southwest,
                                      northeast: northeast),
                                  50, // padding
                                ),
                              );
                            }
                          },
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
                              'You don\'t have any client.\n Add client'.tr,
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
                      stream: GetCustomerContactClientListRXObj.dataFetcher,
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
                        final filteredCustomers = customers.where((customer) {
                          final name = customer.ownerName?.toLowerCase() ?? '';
                          final company =
                              customer.companyName?.toLowerCase() ?? '';
                          return name.contains(searchQuery) ||
                              company.contains(searchQuery);
                        }).toList();

                        if (filteredCustomers.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.all(24.h),
                              child: Text(
                                'No clients found.'.tr,
                                style: TextFontStyle.textStyle16RobotoW500
                                    .copyWith(
                                  color:
                                      AppColor.c707579.withValues(alpha: 0.7),
                                ),
                              ),
                            ),
                          );
                        }

                        // 📍 BUILD MARKERS FROM LAT/LNG

                        for (var customer in filteredCustomers) {
                          if (customer.latitude != null &&
                              customer.longitude != null) {
                            markers.add(
                              Marker(
                                markerId: MarkerId(customer.id.toString()),
                                position: LatLng(
                                  double.tryParse(
                                          customer.latitude.toString()) ??
                                      0.0,
                                  double.tryParse(
                                          customer.longitude.toString()) ??
                                      0.0,
                                ),
                              ),
                            );
                          }
                        }

                        return ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(horizontal: 11.w),
                          itemCount: filteredCustomers.length,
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
                                        await GetCustomerContactClientDetailsRXObj
                                            .getAllCustomerClientDetails(
                                                data.id!);

                                    Navigator.of(context, rootNavigator: true)
                                        .pop();

                                    if (getCustomerSuccess) {
                                      // ToastUtil.showShortToast(
                                      //     'Client details show successfully'
                                      //         .tr);
                                      NavigationService.navigateTo(
                                          Routes.cCustomersDetails);
                                    }
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Text(data.latitude.toString()),
                                      // Text(data.longitude.toString()),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data.companyName ??
                                                'No Company Name'.tr,
                                            style: TextFontStyle
                                                .textStyle16c1B1B1DEinterW600,
                                          ),
                                          UIHelper.verticalSpace(4.h),
                                          Text(
                                            data.ownerName ?? 'Unknown'.tr,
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
                                              color: Colors.blue,
                                            ),
                                            child: Center(
                                              child: Text(
                                                'client'.tr,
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
            if (showButtons) ...[
              Positioned.fill(
                child: Container(
                  color: Colors.white.withValues(alpha: 1), // solid background
                  // If you want a dim effect instead:
                  // color: Colors.black.withOpacity(0.3),
                ),
              ),
              Positioned(
                bottom: 150,
                left: MediaQuery.of(context).size.width / 2 - 175.w,
                child: Column(
                  children: [
                    buildLoginButton(
                      index: 0,
                      title: "Add a Contact".tr,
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
                      title: "Scan a Business Card".tr,
                      iconPath: AppImages.scanner,
                      onTap: () {
                        NavigationService.navigateTo(Routes.scannerScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 1,
                      title: "Import from CSV".tr,
                      iconPath: AppImages.folder,
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.importFromCsvScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 2,
                      title: "Import from Contacts".tr,
                      iconPath: AppImages.folder,
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.prospectContactScreen);
                      },
                    ),
                    UIHelper.verticalSpace(10.h),
                    buildLoginButton(
                      index: 3,
                      title: "Import from Google".tr,
                      iconPath: AppImages.reped,
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.prospectNareMeScreen);
                      },
                    ),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // floatingActionButton: CustomFloatingActionButton(
      //   showButtons: showButtons,
      //   onTap: () {
      //     setState(() {
      //       showButtons = !showButtons;
      //       noDataShow = false;
      //     });
      //   },
      //   icons: AppImages.add_image,
      //   removeIcon: AppImages.minus_image,
      // ),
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
