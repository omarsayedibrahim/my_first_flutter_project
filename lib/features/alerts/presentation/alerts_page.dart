import 'package:flutter/material.dart';
import '../../home/presentation/home_page.dart';
import '../../report/presentation/report_page.dart';
import '../../profile/presentation/profile_page.dart';
import 'blackspot_page.dart';
import 'heavy_traffic_page.dart';
import 'map_page.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/header_bg.jpg',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 16),

                // Header
                Row(
                  children: [
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Alerts",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 56), // Balance the back button
                  ],
                ),

                const SizedBox(height: 24),

                // List
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _alertCard(
                          iconWidget: const Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 40),
                          title: "Accident in your area",
                          subtitle: "New Cairo south Teseen\n3 min ago",
                          isHighlighted: true,
                        ),
                        const SizedBox(height: 16),
                        _alertCard(
                          iconWidget: const Icon(Icons.warning, color: Color(0xFFF3C05D), size: 40),
                          title: "Black spot Warning",
                          subtitle: "High accident rate near El-Tahir Bridge\n11 min ago",
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const BlackSpotPage()));
                          },
                        ),
                        const SizedBox(height: 16),
                        _alertCard(
                          iconWidget: _buildStackedCars(),
                          title: "Heavy Traffic nearby",
                          subtitle: "Delays near Mobil Station, New Cairo\n20 min ago",
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const HeavyTrafficPage()));
                          },
                        ),
                        const SizedBox(height: 16),
                        _alertCard(
                          iconWidget: const Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 40),
                          title: "Accident in your area",
                          subtitle: "Tahrir square\n1 hour ago",
                          isHighlighted: true,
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
                        child: const _NavItem(icon: Icons.home_outlined, label: "Home"),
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
    );
  }

  Widget _buildStackedCars() {
    return SizedBox(
      width: 44,
      height: 40,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned(
            left: 14, top: 0,
            child: Icon(Icons.directions_car_outlined, color: Colors.redAccent, size: 28),
          ),
          const Positioned(
            left: 7, top: 6,
            child: Icon(Icons.directions_car_outlined, color: Colors.redAccent, size: 28),
          ),
          Positioned(
            left: 0, top: 12,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(color: Color(0xFF2E1C1D), spreadRadius: 2, blurRadius: 2)
                ],
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.directions_car_outlined, color: Colors.redAccent, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _alertCard({
    required Widget iconWidget,
    required String title,
    required String subtitle,
    bool isHighlighted = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF2E1C1D),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isHighlighted ? Colors.blueAccent.withOpacity(0.8) : Colors.redAccent.withOpacity(0.3), width: isHighlighted ? 1.5 : 1.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 44, child: Center(child: iconWidget)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.white.withOpacity(0.4), size: 20),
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