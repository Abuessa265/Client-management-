import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';
import 'package:url_launcher/url_launcher.dart';

const String googleApiKey = "AIzaSyAJHUQtT2_81PAILlzY30v7T3nPojmeUwU";

class AllMapScreen extends StatefulWidget {
  const AllMapScreen({super.key});

  @override
  State<AllMapScreen> createState() => _AllMapScreenState();
}

class _AllMapScreenState extends State<AllMapScreen> {
  Position? _currentPosition;
  GoogleMapController? _mapController;
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};
  List<LatLng> selectedStops = [];
  String distanceText = "";
  String durationText = "";

  StreamSubscription<Position>? _positionStream;

  // search fields
  final List<TextEditingController> _controllers = [];
  final List<List<dynamic>> _results = [];
  final List<Timer?> _debouncers = [];
  List<dynamic> _apiMarkerData = [];

  @override
  void initState() {
    super.initState();
    _determinePosition();
    _startPositionStream();
    _addNewSearchField(); // keep one search field
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    for (var c in _controllers) {
      c.dispose();
    }
    for (var d in _debouncers) {
      d?.cancel();
    }
    super.dispose();
  }

  Future<void> _determinePosition() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) return;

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

  void _startPositionStream() {
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
      ),
    ).listen((Position position) {
      setState(() {
        _currentPosition = position;
      });
      if (_mapController != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(LatLng(position.latitude, position.longitude)),
        );
      }
      _drawRoute();
    });
  }

  void _searchLocation(int index, String input) {
    if (input.isEmpty) {
      setState(() => _results[index] = []);
      return;
    }
    final results = _apiMarkerData
        .where((item) =>
            (item.ownerName ?? "")
                .toLowerCase()
                .contains(input.toLowerCase()) ||
            (item.companyName ?? "")
                .toLowerCase()
                .contains(input.toLowerCase()))
        .toList();
    setState(() => _results[index] = results);
  }

  void _selectFromSearch(int index, dynamic customer) {
    if (customer.latitude != null && customer.longitude != null) {
      LatLng latLng = LatLng(customer.latitude!, customer.longitude!);
      _mapController?.animateCamera(CameraUpdate.newLatLngZoom(latLng, 15));
      _addStop(latLng);
      setState(() {
        _results[index] = [];
        _controllers[index].text = customer.ownerName ?? "";
      });
    }
  }

  void _addNewSearchField() {
    setState(() {
      _controllers.add(TextEditingController());
      _results.add([]);
      _debouncers.add(null);
    });
  }

  BitmapDescriptor _getMarkerColor(String type) {
    switch (type.toLowerCase()) {
      case "prospect":
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
      case "customer":
        return BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueYellow);
      case "inactive":
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
      default:
        return BitmapDescriptor.defaultMarker;
    }
  }

  void _addStop(LatLng latLng) {
    if (!selectedStops.contains(latLng)) {
      setState(() {
        selectedStops.add(latLng);
      });
      _drawRoute();
    }
  }

  Future<void> _drawRoute() async {
    if (_currentPosition == null || selectedStops.isEmpty) return;

    LatLng origin =
        LatLng(_currentPosition!.latitude, _currentPosition!.longitude);
    LatLng destination = selectedStops.last;

    String waypoints = "";
    if (selectedStops.length > 1) {
      final midStops = selectedStops.sublist(0, selectedStops.length - 1);
      waypoints = "&waypoints=optimize:true|" +
          midStops.map((p) => "${p.latitude},${p.longitude}").join("|");
    }

    final url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}$waypoints&key=$googleApiKey";

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if ((data["routes"] as List).isNotEmpty) {
        final route = data["routes"][0];
        final points = _decodePolyline(route["overview_polyline"]["points"]);

        setState(() {
          polylines.clear();
          polylines.add(
            Polyline(
              polylineId: const PolylineId("route"),
              points: points,
              color: AppColor.c1570EF,
              width: 5,
            ),
          );

          double totalDistanceMeters = 0;
          double totalDurationSeconds = 0;
          for (var leg in route["legs"]) {
            totalDistanceMeters += leg["distance"]["value"];
            totalDurationSeconds += leg["duration"]["value"];
          }

          distanceText =
              "Total: ${(totalDistanceMeters / 1000).toStringAsFixed(2)} km";
          durationText =
              "Total: ${(totalDurationSeconds / 60).toStringAsFixed(0)} mins";
        });
      }
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, lat = 0, lng = 0;

    while (index < encoded.length) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return points;
  }

  /// 🔗 Launch Google Maps app/web with selectedStops
  Future<void> _launchGoogleMaps() async {
    if (selectedStops.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No stops selected")),
      );
      return;
    }

    final origin = selectedStops.first;
    final destination = selectedStops.last;

    String waypoints = "";
    if (selectedStops.length > 2) {
      final midStops = selectedStops.sublist(1, selectedStops.length - 1);
      waypoints = "&waypoints=" +
          midStops.map((p) => "${p.latitude},${p.longitude}").join("|");
    }

    final url =
        "https://www.google.com/maps/dir/?api=1&origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}$waypoints&travelmode=driving";

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch Google Maps";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            UIHelper.verticalSpace(20.h),

            /// 🔎 Only Main Search field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: _buildSearchField(0),
            ),

            // StreamBuilder for markers
            StreamBuilder(
              stream: GetAllMapShowRXObj.dataFetcher,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final data = snapshot.data!.data!;
                _apiMarkerData = data;
                markers.clear();

                for (var customer in data) {
                  if (customer.latitude != null && customer.longitude != null) {
                    markers.add(
                      Marker(
                        markerId: MarkerId(customer.id.toString()),
                        position:
                            LatLng(customer.latitude!, customer.longitude!),
                        icon: _getMarkerColor(
                            customer.contactType.toString().split('.').last),
                        infoWindow: InfoWindow(
                          title: customer.ownerName ?? "",
                          snippet: customer.companyName ?? "",
                        ),
                        onTap: () {
                          _addStop(
                              LatLng(customer.latitude!, customer.longitude!));
                        },
                      ),
                    );
                  }
                }
                return const SizedBox();
              },
            ),

            // Map
            Expanded(
              child: Stack(
                children: [
                  _currentPosition == null
                      ? const Center(child: CircularProgressIndicator())
                      : GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: LatLng(
                              _currentPosition!.latitude,
                              _currentPosition!.longitude,
                            ),
                            zoom: 15,
                          ),
                          markers: markers,
                          polylines: polylines,
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          gestureRecognizers: <Factory<
                              OneSequenceGestureRecognizer>>{
                            Factory<OneSequenceGestureRecognizer>(
                                () => EagerGestureRecognizer()),
                          },
                          onMapCreated: (controller) =>
                              _mapController = controller,
                        ),
                  if (distanceText.isNotEmpty && durationText.isNotEmpty)
                    Positioned(
                      top: 50,
                      left: 10,
                      right: 70,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "Distance: $distanceText | Duration: $durationText",
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  Positioned(
                    left: 16.w,
                    right: 16.w,
                    bottom: 30.h,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 50.0),
                      child: CustomCancelButton(
                        btnText: 'Go to Google map'.tr,
                        onCall: _launchGoogleMaps,
                      ),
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

  /// reusable builder for searchfield + results
  Widget _buildSearchField(int index) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5.r)],
          ),
          child: Row(
            children: [
              SvgPicture.asset(AppImages.maps),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                child: TextField(
                  controller: _controllers[index],
                  onChanged: (value) {
                    if (_debouncers[index]?.isActive ?? false) {
                      _debouncers[index]!.cancel();
                    }
                    _debouncers[index] = Timer(
                      const Duration(milliseconds: 300),
                      () => _searchLocation(index, value.trim()),
                    );
                  },
                  decoration: InputDecoration(
                    fillColor: AppColor.cFFFFFF,
                    hintText: 'Search...'.tr,
                    hintStyle: TextFontStyle.textStyle13PoppinsW400,
                    border: InputBorder.none,
                  ),
                ),
              ),
              const Icon(Icons.search, color: Colors.black),
            ],
          ),
        ),
        if (_results[index].isNotEmpty)
          Container(
            height: 200.h,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5.r)],
            ),
            child: ListView.builder(
              itemCount: _results[index].length,
              itemBuilder: (context, i) {
                final customer = _results[index][i];
                return ListTile(
                  title: Text(customer.ownerName ?? ""),
                  subtitle: Text(customer.companyName ?? ""),
                  leading: const Icon(Icons.location_on),
                  onTap: () => _selectFromSearch(index, customer),
                );
              },
            ),
          ),
      ],
    );
  }
}
