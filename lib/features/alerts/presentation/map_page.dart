import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

import '../../home/presentation/home_page.dart';
import '../../report/presentation/report_page.dart';
import '../../profile/presentation/profile_page.dart';
import 'blackspot_page.dart';
import 'heavy_traffic_page.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoading = true);
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) setState(() => _isLoading = false);
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      if (mounted) {
        setState(() {
          _currentPosition = position;
          _isLoading = false;
        });
        if (_mapController != null) {
          _mapController!.animateCamera(CameraUpdate.newLatLngZoom(
              LatLng(position.latitude, position.longitude), 14.5));
        }
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFF2A1B1B);
    const bgBottom = Color(0xFF120D0D);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/header_bg.jpg', fit: BoxFit.cover, alignment: Alignment.topCenter),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.35)), // brighter background
          ),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            const SizedBox(height: 10),
                            Center(
                              child: Image.asset(
                                'assets/images/Logo.png',
                                width: 180, // larger logo exactly like screenshot
                                height: 180,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Live Traffic",
                              style: TextStyle(
                                color: Color(0xFFD3625A),
                                fontSize: 24, // larger text
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 20),
                            _buildLegendRow(),
                            const SizedBox(height: 16),
                        
                        /// Map Container
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          height: 300,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.blueAccent.withOpacity(0.4), width: 1.5), // Subtle blue border like screenshot mock
                            color: const Color(0xFF1E2124),
                          ),
                          child: Stack(
                            children: [
                              GoogleMap(
                                initialCameraPosition: _currentPosition != null
                                    ? CameraPosition(target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude), zoom: 14.5)
                                    : const CameraPosition(target: LatLng(30.0444, 31.2357), zoom: 12),
                                onMapCreated: (controller) => _mapController = controller,
                                trafficEnabled: true,
                                myLocationEnabled: true,
                                myLocationButtonEnabled: false, // Disabling native button for custom UI
                                zoomControlsEnabled: false, // Disabling native zoom for custom UI
                                compassEnabled: false,
                                markers: _currentPosition != null ? {
                                  Marker(
                                    markerId: const MarkerId('warning_pin'),
                                    position: LatLng(_currentPosition!.latitude + 0.005, _currentPosition!.longitude + 0.005),
                                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (_) => const HeavyTrafficPage()));
                                    },
                                  ),
                                  Marker(
                                    markerId: const MarkerId('blackspot_pin'),
                                    position: LatLng(_currentPosition!.latitude - 0.004, _currentPosition!.longitude - 0.003),
                                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (_) => const BlackSpotPage()));
                                    },
                                  )
                                } : {},
                              ),
                              
                              // Custom Floating Map Controls (Target/Refresh, Plus, Minus)
                              Positioned(
                                top: 16, right: 16,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E2124).withOpacity(0.95),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                                  ),
                                  child: Column(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.my_location, color: Colors.white70, size: 22),
                                        onPressed: _getCurrentLocation, // Refreshes and animates to location
                                      ),
                                      Container(height: 1, width: 30, color: Colors.white.withOpacity(0.1)),
                                      IconButton(
                                        icon: const Icon(Icons.add, color: Colors.white70, size: 22),
                                        onPressed: () {
                                          _mapController?.animateCamera(CameraUpdate.zoomIn());
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.remove, color: Colors.white70, size: 22),
                                        onPressed: () {
                                          _mapController?.animateCamera(CameraUpdate.zoomOut());
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        /// Refresh Button
                        SizedBox(
                          width: 140,
                          height: 44,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4A1A1B),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                              elevation: 0,
                            ),
                            onPressed: _getCurrentLocation,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _isLoading 
                                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.redAccent, strokeWidth: 2))
                                    : const Icon(Icons.refresh, color: Colors.redAccent, size: 20),
                                const SizedBox(width: 8),
                                const Text("Refresh", style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        _buildLegendRow(),
                        const SizedBox(height: 30),
                      ],
                    ),
                    
                    // Fixed floating badge positioned correctly according to screenshot
                    Positioned(
                      top: 10, right: 20,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Stack(
                          alignment: Alignment.topRight,
                          clipBehavior: Clip.none,
                          children: [
                            const Icon(Icons.notifications, color: Colors.white70, size: 28),
                            Positioned(
                              top: -4, right: -4,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: const BoxDecoration(
                                  color: Colors.redAccent,
                                  shape: BoxShape.circle,
                                ),
                                child: const Text("4", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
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
                        child: const _NavItem(icon: Icons.home_outlined, label: "Home"),
                      ),
                      const _NavItem(icon: Icons.location_on_outlined, label: "Map", active: true),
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
    );
  }

  Widget _buildLegendRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF241516).withOpacity(0.85),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _legendItem(Colors.greenAccent, "Low"),
          _legendItem(Colors.orangeAccent, "Medium"),
          _legendItem(Colors.redAccent, "High"),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12, height: 12,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 2), color: Colors.transparent),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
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