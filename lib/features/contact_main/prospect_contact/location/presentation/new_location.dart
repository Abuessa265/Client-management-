import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart'; // <-- Add this import
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

const String googleApiKey =
    "AIzaSyBZdT2IuOrX2dW1BBZrRVsgl7i8CFMnx5s"; // Replace with your API key

class NewLocation extends StatefulWidget {
  const NewLocation({super.key});

  @override
  State<NewLocation> createState() => _NewLocationState();
}

class _NewLocationState extends State<NewLocation> {
  Position? _currentPosition;
  GoogleMapController? _mapController;
  LatLng? _selectedPoint;
  String? _selectedPlaceName;

  // For search
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  List<dynamic> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return;
    }
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _currentPosition = position;
    });
    if (_mapController != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLng(LatLng(position.latitude, position.longitude)),
      );
    }
  }

  // When user taps on the map
  void _onMapTap(LatLng tappedPoint) async {
    setState(() {
      _selectedPoint = tappedPoint;
      _selectedPlaceName = "Loading...";
    });

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          tappedPoint.latitude, tappedPoint.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String name =
            "${place.name ?? ''}, ${place.locality ?? ''}, ${place.country ?? ''}";
        setState(() {
          _selectedPlaceName = name;
        });
      } else {
        setState(() {
          _selectedPlaceName = "Unknown Place";
        });
      }
    } catch (e) {
      setState(() {
        _selectedPlaceName = "Unknown Place";
      });
    }
  }

  Future<void> _searchLocation(String input) async {
    if (input.isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }

    // final url =
    //     "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$googleApiKey&components=country:bd";
    final url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$googleApiKey";

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _searchResults = data['predictions'];
      });
    }
  }

  Future<void> _selectPlace(String placeId) async {
    final url =
        "https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$googleApiKey";

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final location = data['result']['geometry']['location'];
      final placeName = data['result']['name'] ?? '';

      LatLng latLng = LatLng(location['lat'], location['lng']);

      _mapController?.animateCamera(CameraUpdate.newLatLngZoom(latLng, 14));

      setState(() {
        _selectedPoint = latLng;
        _selectedPlaceName = placeName;
        _searchResults = [];
        _searchController.text = placeName;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            UIHelper.verticalSpace(20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 5.r)
                      ],
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(AppImages.maps),
                        UIHelper.horizontalSpace(8.w),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (value) {
                              if (_debounce?.isActive ?? false)
                                _debounce!.cancel();
                              _debounce =
                                  Timer(const Duration(milliseconds: 300), () {
                                _searchLocation(value.trim());
                              });
                            },
                            decoration: InputDecoration(
                              fillColor: AppColor.cFFFFFF,
                              hintText: 'Search',
                              hintStyle: TextFontStyle.textStyle13PoppinsW400,
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                            ),
                          ),
                        ),
                        // Icon(Icons.mic, color: AppColor.c000000),
                        // UIHelper.horizontalSpace(8.w),
                        // CircleAvatar(
                        //     radius: 20, child: Image.asset(AppImages.profile)),
                      ],
                    ),
                  ),
                  if (_searchResults.isNotEmpty)
                    Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 5.r)
                        ],
                      ),
                      child: ListView.builder(
                        itemCount: _searchResults.length,
                        itemBuilder: (context, index) {
                          final prediction = _searchResults[index];
                          return ListTile(
                            title: Text(prediction['description']),
                            leading: const Icon(Icons.location_on),
                            onTap: () => _selectPlace(prediction['place_id']),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  _currentPosition == null
                      ? const Center(child: CircularProgressIndicator())
                      : GoogleMap(
                          mapType: MapType.normal,
                          initialCameraPosition: CameraPosition(
                            target: LatLng(_currentPosition!.latitude,
                                _currentPosition!.longitude),
                            zoom: 14,
                          ),
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          onMapCreated: (controller) =>
                              _mapController = controller,
                          onTap: _onMapTap,
                          markers: _selectedPoint == null
                              ? {}
                              : {
                                  Marker(
                                    markerId:
                                        const MarkerId('selected-location'),
                                    position: _selectedPoint!,
                                    infoWindow: InfoWindow(
                                        title: _selectedPlaceName ??
                                            'Selected Location'),
                                  ),
                                },
                        ),
                  Positioned(
                    left: 16.w,
                    right: 16.w,
                    bottom: 30.h,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_selectedPoint != null)
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, {
                                'name': _selectedPlaceName ?? "Unknown Place",
                                'latitude': _selectedPoint!.latitude,
                                'longitude': _selectedPoint!.longitude,
                              });
                            },
                            child: const Text('Confirm Location'),
                          ),
                        UIHelper.verticalSpace(12.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 50.0),
                          child: CustomCancelButton(
                            btnText: 'Go back',
                            onCall: () {
                              NavigationService.goBack();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
