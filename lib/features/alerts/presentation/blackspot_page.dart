import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

import 'alerts_page.dart';
import 'map_page.dart';
import '../../home/presentation/home_page.dart';
import '../../report/presentation/report_page.dart';
import '../../profile/presentation/profile_page.dart';

class BlackSpotPage extends StatefulWidget {
  const BlackSpotPage({super.key});

  @override
  State<BlackSpotPage> createState() => _BlackSpotPageState();
}

class _BlackSpotPageState extends State<BlackSpotPage> {
  String _currentAddress = "El-Tahir Bridge";
  bool _isLoadingLocation = true;
  Position? _currentPosition;
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _isLoadingLocation = false);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _isLoadingLocation = false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _isLoadingLocation = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      if (mounted) {
        setState(() {
          _currentPosition = position;
        });

        if (_mapController != null) {
          _mapController!.animateCamera(CameraUpdate.newLatLngZoom(
              LatLng(position.latitude, position.longitude), 16));
        }
      }

      List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String street = place.street ?? "";
        String subLocality = place.subLocality ?? "";
        
        List<String> addressParts = [street, subLocality].where((part) => part.isNotEmpty).toList();
        
        setState(() {
          _currentAddress = addressParts.isNotEmpty ? addressParts.join(', ') : "Unknown location";
          _isLoadingLocation = false;
        });
      } else {
        setState(() => _isLoadingLocation = false);
      }
    } catch (e) {
      setState(() => _isLoadingLocation = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFF2A1B1B);
    const bgBottom = Color(0xFF120D0D);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(-0.1, -0.4),
            radius: 1.25,
            colors: [bgTop, bgBottom],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/header_bg.jpg',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.35)), // Darken bg slightly
            ),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  /// Back + Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(Icons.arrow_back, color: Colors.white70, size: 28),
                        ),
                        const Expanded(
                          child: Center(
                            child: Text(
                              "Alerts Details",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 28), // balance back arrow
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          /// Warning card
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E2021).withOpacity(0.95),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: const Color(0xFFB92C2B), width: 1.5),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(top: 4.0),
                                  child: Icon(
                                    Icons.report_problem_outlined,
                                    color: Color(0xFFD63131),
                                    size: 38,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Black spot Warning",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        _isLoadingLocation 
                                          ? "Locating nearest black spot...\n11 min ago"
                                          : "High accident rate near $_currentAddress\n11 min ago",
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.65),
                                          fontSize: 13.5,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// Map placeholder card
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            height: 210,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: const Color(0xFF1E2124),
                              border: Border.all(color: Colors.white.withOpacity(0.1)),
                            ),
                            child: GoogleMap(
                              initialCameraPosition: _currentPosition != null
                                  ? CameraPosition(
                                      target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
                                      zoom: 16)
                                  : const CameraPosition(
                                      target: LatLng(30.0444, 31.2357), // Default Cairo
                                      zoom: 12),
                              onMapCreated: (controller) => _mapController = controller,
                              myLocationEnabled: true,
                              zoomControlsEnabled: false,
                              compassEnabled: false,
                              mapToolbarEnabled: false,
                              markers: _currentPosition != null ? {
                                Marker(
                                  markerId: const MarkerId('blackspot_point'),
                                  position: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
                                  icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                                )
                              } : {},
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// Safety Instructions
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E2021).withOpacity(0.95),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: const Color(0xFF4A2022), width: 1.5),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Stack(
                                      alignment: Alignment.center,
                                      children: const [
                                        Icon(Icons.shield_outlined, color: Color(0xFFCE3030), size: 28),
                                        Icon(Icons.priority_high, color: Color(0xFFCE3030), size: 12),
                                      ],
                                    ),
                                    const SizedBox(width: 12),
                                    const Text(
                                      "Safety Instructions",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 18,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                Padding(
                                  padding: const EdgeInsets.only(left: 4),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _bulletText("Avoid this route and use alternative\nroads if possible."),
                                      const SizedBox(height: 12),
                                      _bulletText("Proceed with caution if in vicinity."),
                                      const SizedBox(height: 12),
                                      _bulletText("Stay tuned to further updates."),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  /// Bottom Navigation Bar
                  Container(
                    margin: const EdgeInsets.only(left: 10, right: 10, bottom: 24, top: 4),
                    height: 78,
                    decoration: BoxDecoration(
                      color: const Color(0xFF241516),
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: const Color(0xFF513033), width: 1.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pushAndRemoveUntil(context, PageRouteBuilder(pageBuilder: (_,__,___) => const HomePage(), transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero), (route) => false),
                          child: const _NavItem(icon: Icons.home_outlined, label: "Home", active: true),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_,__,___) => const MapPage(), transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero)),
                          child: const _NavItem(icon: Icons.location_on_outlined, label: "Map"),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_,__,___) => const ReportPage(), transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero)),
                          child: const _NavItem(icon: Icons.add, label: "Report"),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_,__,___) => const ProfilePage(), transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero)),
                          child: const _NavItem(icon: Icons.person, label: "Profile"),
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

  Widget _bulletText(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "•  ",
          style: TextStyle(color: Colors.white54, fontSize: 16, height: 1.3),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14.5,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _NavItem({required this.icon, required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFFE8867A);
    const inactiveColor = Color(0xFF9E9293);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: icon == Icons.add ? 32 : 28, color: active ? activeColor : inactiveColor),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: active ? activeColor : inactiveColor,
            fontSize: 13,
            fontWeight: active ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}