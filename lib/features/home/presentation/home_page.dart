import 'package:flutter/material.dart';
import '../../report/presentation/report_page.dart';
import '../../alerts/presentation/alerts_page.dart';
import '../../alerts/presentation/map_page.dart';
import '../../profile/presentation/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
        child: SafeArea(
          child: Column(
            children: [
              /// Header / Logo
              SizedBox(
                width: double.infinity,
                height: 320,
                child: Stack(
                  children: [
                    // Background — Dark Highway Image
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/highway_bg.jpeg',
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                      ),
                    ),

                    // Bell
                    Positioned(
                      top: 12, right: 12,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.50),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.notifications, color: Colors.white, size: 26),
                          ),
                          Positioned(
                            top: -2, right: -2,
                            child: Container(
                              width: 22, height: 22,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF44336),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text('4', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Logo + text
                    Positioned.fill(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/Logo.png',
                            width: 190,
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "EMERGENCY RESPONSE AI",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFFE8541A),
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "AI-Powered Emergency & Traffic System",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildCard(
                        icon: Icons.emergency_share,
                        title: "Report Emergency",
                        subtitle: "Alert authorities of an incident",
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportPage())),
                      ),
                      _buildCard(
                        icon: Icons.location_on_outlined,
                        title: "Traffic Map",
                        subtitle: "View live traffic updates",
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MapPage())),
                      ),
                      _buildCard(
                        icon: Icons.notifications_none_outlined,
                        title: "Alerts",
                        subtitle: "See latest notifications",
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlertsPage())),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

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
                    const _NavItem(icon: Icons.home_outlined, label: "Home", active: true),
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
      ),
    );
  }

  Widget _buildCard({required IconData icon, required String title, required String subtitle, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          decoration: BoxDecoration(
            color: const Color(0xFF2A1C1D),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF4A2A2D), width: 1.0),
          ),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFFE8867A), size: 34),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w400, letterSpacing: 0.3)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 13)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.4), size: 30),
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
        Icon(icon, size: icon == Icons.add ? 32 : 28, color: active ? activeColor : inactiveColor),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: active ? activeColor : inactiveColor, fontSize: 13,
            fontWeight: active ? FontWeight.w500 : FontWeight.w400)),
      ],
    );
  }
}