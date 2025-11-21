import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_text_from_field.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class InactiveScreen extends StatefulWidget {
  const InactiveScreen({super.key});

  @override
  State<InactiveScreen> createState() => _InactiveScreenState();
}

class _InactiveScreenState extends State<InactiveScreen> {
  bool isMapIcon = true;
  bool showMapImage = false;
  String searchText = ""; // store search value
  bool noDataShow = true;
  GoogleMapController? _mapController;
  Set<Marker> markers = {};
  bool dataShow = false;

  String _getInitials(String name) {
    final words = name.trim().split(RegExp(r'\s+'));
    if (words.length == 1) return words[0][0].toUpperCase();
    return words.take(2).map((word) => word[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SizedBox.expand(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 13.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Search and Map Icon Row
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
                            onChanged: (value) {
                              setState(() {
                                searchText = value.toLowerCase();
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

                // Show Google Maps Image conditionally
                if (showMapImage)
                  // Container(
                  //   width: 386.w,
                  //   height: 437.h,
                  //   decoration: BoxDecoration(
                  //     image: DecorationImage(
                  //       image: AssetImage('assets/icons/googleMaps.png'),
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),
                  SizedBox(
                    width: 386.w,
                    height: 437.h,
                    child: GoogleMap(
                      initialCameraPosition: const CameraPosition(
                        target: LatLng(23.8103, 90.4125),
                        // target: LatLng(0, 0),
                        zoom: 50,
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
                                  southwest: southwest, northeast: northeast),
                              50, // padding
                            ),
                          );
                        }
                      },
                    ),
                  ),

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
                          'You dont have any inactive.\n Add inactive',
                          style: TextFontStyle.textStyle16RobotoW500.copyWith(
                            color: AppColor.c707579.withValues(alpha: 0.7),
                          ),
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  ),

                UIHelper.verticalSpace(10.h),

                StreamBuilder(
                  stream: GetInactiveListRXObj.dataFetcher,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColor.c5F57FF,
                        ),
                      );
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('Error: ${snapshot.error}'),
                      );
                    } else if (!snapshot.hasData ||
                        snapshot.data?.data?.inactiveList == null ||
                        snapshot.data!.data!.inactiveList!.isEmpty) {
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

                    final inactiveList =
                        snapshot.data?.data?.inactiveList ?? [];

                    // Filter by search text
                    final filteredList = inactiveList.where((item) {
                      final companyName = item.companyName?.toLowerCase() ?? '';
                      final ownerName = item.ownerName?.toLowerCase() ?? '';
                      return companyName.contains(searchText) ||
                          ownerName.contains(searchText);
                    }).toList();

                    if (filteredList.isEmpty) {
                      return Center(
                        child: Text('No matching results'),
                      );
                    }

                    // 📍 BUILD MARKERS FROM LAT/LNG

                    for (var customer in filteredList) {
                      if (customer.longitude != null &&
                          customer.longitude != null) {
                        markers.add(
                          Marker(
                            markerId: MarkerId(customer.id.toString()),
                            position: LatLng(
                              double.tryParse(customer.latitude.toString()) ??
                                  0.0,
                              double.tryParse(customer.longitude.toString()) ??
                                  0.0,
                            ),
                          ),
                        );
                      }
                    }

                    return SizedBox(
                      height: 500.h,
                      child: ListView.builder(
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final inactiveData = filteredList[index];
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 8.h, horizontal: 20.w),
                            child: Container(
                              height: 80.h,
                              decoration: BoxDecoration(
                                color: AppColor.cFFFFFF,
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        ClipOval(
                                          child: Container(
                                            height: 50.w,
                                            width: 50.w,
                                            color: Colors.green,
                                            child: Center(
                                              child: Text(
                                                _getInitials(
                                                  inactiveData.companyName
                                                      .toString(),
                                                ),
                                                style: TextFontStyle
                                                    .textStyle20PoppinsW600
                                                    .copyWith(
                                                        color:
                                                            AppColor.cFFFFFF),
                                              ),
                                            ),
                                          ),
                                        ),
                                        UIHelper.horizontalSpace(12.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              inactiveData.companyName
                                                  .toString(),
                                              style: TextFontStyle
                                                  .textStyle16RobotoW500,
                                            ),
                                            Text(
                                              inactiveData.ownerName.toString(),
                                              style: TextFontStyle
                                                  .textStyle10PoppinsW400
                                                  .copyWith(
                                                      color: AppColor.c838484),
                                            ),
                                            UIHelper.verticalSpace(6.w),
                                            Container(
                                              height: 20.h,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(13.r),
                                                color: Colors.green,
                                              ),
                                              child: Center(
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 8.0),
                                                  child: Text(
                                                    'Inactive',
                                                    style: TextFontStyle
                                                        .textStyle10PoppinsW400
                                                        .copyWith(
                                                            color:
                                                                Colors.white),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppIcons.threedot),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
