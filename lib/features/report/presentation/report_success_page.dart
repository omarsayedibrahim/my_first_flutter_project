import 'package:flutter/material.dart';
import '../../home/presentation/home_page.dart';
import '../../alerts/presentation/alerts_page.dart';
import '../../alerts/presentation/map_page.dart';
import '../../report/presentation/report_page.dart';
import '../../profile/presentation/profile_page.dart';

class ReportSuccessPage extends StatelessWidget {
  const ReportSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFF2A1B1B);
    const bgBottom = Color(0xFF120D0D);
    const accent = Color(0xFF932725);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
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
              // ===== Top image section =====
              SizedBox(
                width: double.infinity,
                height: 320,
                child: Stack(
                  children: [
                    // Highway background image
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/header_bg.jpg',
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                    // Subtle dark overlay
                    Positioned.fill(
                      child: Container(color: Colors.black.withOpacity(0.20)),
                    ),
                    // Shield — add success_shield.jpg to assets/images/ and pubspec.yaml to show it
                    // For now showing the logo as placeholder
                    Center(
                      child: Image.asset(
                        'assets/images/sucesss_shield.png',
                        width: 220,
                        height: 220,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),

              // ===== Text content =====
              const SizedBox(height: 32),

              const Text(
                "Emergency Reported\nSuccesfully",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFE8C8C9),
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  height: 1.25,
                ),
              ),

              const SizedBox(height: 12),

              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "Emergency ID ",
                      style: TextStyle(
                        color: Color(0xFFA17F83),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: "#ER-00143",
                      style: TextStyle(
                        color: Color(0xFFE2A087),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // ===== Back to Home button =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const HomePage()),
                            (route) => false,
                      );
                    },
                    child: const Text(
                      "Back to Home",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Spacer(),

              // ===== Bottom Navigation Bar =====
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
        Icon(icon,
            size: icon == Icons.add ? 32 : 28,
            color: active ? activeColor : inactiveColor),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                color: active ? activeColor : inactiveColor,
                fontSize: 13,
                fontWeight: active ? FontWeight.w500 : FontWeight.w400)),
      ],
    );
  }
}