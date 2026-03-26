import 'package:flutter/material.dart';
import '../../home/presentation/home_page.dart';
import '../../report/presentation/report_page.dart';
import '../../alerts/presentation/alerts_page.dart';
import '../../alerts/presentation/map_page.dart';
import '../../auth/presentation/citizen_signup_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFF2A1B1B);
    const bgBottom = Color(0xFF120D0D);
    const accent = Color(0xFF932725);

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
            // Full page background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/header_bg.jpg',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            // Overlay — lighter than before so bg shows well
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.40)),
            ),

            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  /// Header row — centered title + bell on right
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        // Left spacer to balance bell on right
                        const SizedBox(width: 38),
                        const Expanded(
                          child: Center(
                            child: Text(
                              "Profile",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        // Bell icon top-right
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            const Icon(Icons.notifications_none,
                                color: Colors.white, size: 30),
                            Positioned(
                              top: -3, right: -3,
                              child: Container(
                                width: 18, height: 18,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFB24721),
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Text("4",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// Avatar + name row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        // Avatar with red border
                        Container(
                          width: 70, height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.redAccent, width: 2.5),
                          ),
                          child: const CircleAvatar(
                            radius: 35,
                            backgroundImage: AssetImage("assets/images/profile_photo.jpg"),
                            backgroundColor: Color(0xFF3A2020),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Ramy Magdi",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              "Student ID:202201847",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.55),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// Settings rows
                  _settingRow(
                    icon: Icons.notifications_outlined,
                    title: "Notifications",
                    trailing: _togglePill(),
                  ),
                  const SizedBox(height: 10),
                  _settingRow(
                    icon: Icons.language,
                    title: "Language",
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("English",
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.55), fontSize: 13)),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  _settingRow(
                    icon: Icons.lock_outline,
                    title: "Privacy policy",
                    trailing: const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
                  ),

                  const SizedBox(height: 30),

                  /// Logout button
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
                            MaterialPageRoute(builder: (context) => const CitizenSignUpPage()),
                            (route) => false,
                          );
                        },
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.power_settings_new, color: Colors.white, size: 22),
                            SizedBox(width: 10),
                            Text("Logout",
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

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
                        const _NavItem(icon: Icons.person, label: "Profile", active: true),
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

  Widget _settingRow({
    required IconData icon,
    required String title,
    required Widget trailing,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _togglePill() {
    return GestureDetector(
      onTap: () => setState(() => _notificationsEnabled = !_notificationsEnabled),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 46, height: 26,
        decoration: BoxDecoration(
          color: _notificationsEnabled
              ? Colors.redAccent.withOpacity(0.9)
              : Colors.grey.withOpacity(0.4),
          borderRadius: BorderRadius.circular(999),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          alignment:
          _notificationsEnabled ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22, height: 22,
            margin: const EdgeInsets.all(2),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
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