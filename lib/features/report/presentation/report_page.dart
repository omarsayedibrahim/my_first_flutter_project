import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'report_success_page.dart';
import '../../home/presentation/home_page.dart';
import '../../alerts/presentation/alerts_page.dart';
import '../../alerts/presentation/map_page.dart';
import '../../profile/presentation/profile_page.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  int _selectedType = 0;
  File? _selectedImage;
  String _currentAddress = "Detecting location...";
  bool _isLoadingLocation = true;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoadingLocation = true;
      _currentAddress = "Detecting location...";
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          _currentAddress = "Location services disabled.";
          _isLoadingLocation = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _currentAddress = "Location permission denied.";
            _isLoadingLocation = false;
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _currentAddress = "Location permissions permanently denied.";
          _isLoadingLocation = false;
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String street = place.street ?? "";
        String subLocality = place.subLocality ?? "";
        String locality = place.locality ?? "";
        
        List<String> addressParts = [street, subLocality, locality].where((part) => part.isNotEmpty).toList();
        
        setState(() {
          _currentAddress = addressParts.isNotEmpty ? addressParts.join(', ') : "Unknown address";
          _isLoadingLocation = false;
        });
      } else {
        setState(() {
          _currentAddress = "No address available.";
          _isLoadingLocation = false;
        });
      }
    } catch (e) {
      setState(() {
        _currentAddress = "Failed to detect location.";
        _isLoadingLocation = false;
      });
    }
  }
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) setState(() => _selectedImage = File(image.path));
  }

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFF2A1B1B);
    const bgBottom = Color(0xFF120D0D);
    const accent = Color(0xFF932725);
    const hintGrey = Color(0xFF858484);

    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-0.1, -0.4),
              radius: 1.25,
              colors: [bgTop, bgBottom],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.arrow_back, color: Colors.white),
                            ),
                            const SizedBox(width: 14),
                            const Text("Report Emergency",
                                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800,
                                    decoration: TextDecoration.underline, decorationColor: Colors.white, decorationThickness: 2)),
                          ],
                        ),

                        const SizedBox(height: 28),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _TypeCard(label: "Accident", icon: Icons.directions_car,
                                selected: _selectedType == 0, onTap: () => setState(() => _selectedType = 0)),
                            _TypeCard(label: "Fire", icon: Icons.local_fire_department,
                                selected: _selectedType == 1, onTap: () => setState(() => _selectedType = 1)),
                            _TypeCard(label: "Medical", icon: Icons.medical_services,
                                selected: _selectedType == 2, onTap: () => setState(() => _selectedType = 2)),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.white.withOpacity(0.10)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: _getCurrentLocation,
                                child: _isLoadingLocation 
                                    ? const SizedBox(
                                        width: 28, height: 28, 
                                        child: CircularProgressIndicator(color: Colors.redAccent, strokeWidth: 2))
                                    : Icon(Icons.location_on_outlined, color: Colors.white.withOpacity(0.6), size: 28),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(_currentAddress,
                                        style: TextStyle(color: Colors.white.withOpacity(0.65), fontSize: 13, height: 1.3)),
                                    const SizedBox(height: 5),
                                    Text(_isLoadingLocation ? "Detecting via GPS..." : "Detected via GPS",
                                        style: TextStyle(color: Colors.white.withOpacity(0.40), fontSize: 12)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(children: [
                          const Text("Add Photo ", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                          Text("(Optional)", style: TextStyle(color: Colors.white.withOpacity(0.50), fontSize: 16)),
                        ]),

                        const SizedBox(height: 10),

                        GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: 120, height: 120,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1010),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white.withOpacity(0.08)),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: _selectedImage != null
                                ? Image.file(_selectedImage!, fit: BoxFit.cover)
                                : Center(
                              child: Container(
                                width: 50, height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: const Color(0xFFE8534A), width: 2),
                                ),
                                child: const Icon(Icons.add, color: Color(0xFFE8534A), size: 30),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(children: [
                          const Text("Description ", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                          Text("(Optional)", style: TextStyle(color: Colors.white.withOpacity(0.50), fontSize: 16)),
                        ]),

                        const SizedBox(height: 10),

                        TextField(
                          maxLines: 4,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: "Describe the Emergency....",
                            hintStyle: const TextStyle(color: hintGrey, fontSize: 14),
                            filled: true,
                            fillColor: const Color(0xFF1A0E0E),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.08))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide(color: Colors.redAccent.withOpacity(0.5))),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
                          ),
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity, height: 60,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accent,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                              elevation: 0,
                            ),
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportSuccessPage())),
                            child: const Text("Submit Emergency",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                          ),
                        ),

                        const SizedBox(height: 20),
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
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_,__,___) => const MapPage(), transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero)),
                        child: const _NavItem(icon: Icons.location_on_outlined, label: "Map"),
                      ),
                      const _NavItem(icon: Icons.add, label: "Report", active: true),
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
        ),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TypeCard({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 106, height: 106,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? const Color(0xFFE8534A).withOpacity(0.9) : const Color(0xFFE8534A).withOpacity(0.30),
            width: selected ? 1.5 : 1.0,
          ),
          color: selected ? const Color(0xFFE8534A).withOpacity(0.08) : Colors.white.withOpacity(0.03),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFFE8534A), size: 42),
            const SizedBox(height: 8),
            Text(label, style: TextStyle(color: selected ? Colors.white70 : Colors.white54,
                fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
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
        Text(label, style: TextStyle(color: active ? activeColor : inactiveColor, fontSize: 13,
            fontWeight: active ? FontWeight.w500 : FontWeight.w400)),
      ],
    );
  }
}