import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../auth/presentation/citizen_signup_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => CitizenSignUpPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF211515),
        child: Stack(
          children: [
            // Grid lines background
            CustomPaint(
              size: Size.infinite,
              painter: _GridPainter(),
            ),

            SafeArea(
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 30),

                      // Logo — exact size from code snippet
                      Center(
                        child: SizedBox(
                          width: 200,
                          height: 200,
                          child: Transform.scale(
                            scale: 1.4,
                            child: Image.asset(
                              'assets/images/Logo.png',
                              width: 136.38,
                              height: 196,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Title
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          'EMERGENCY\nRESPONSE AI',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF95250B),
                            fontSize: 40,
                            fontWeight: FontWeight.w400,
                            height: 1.15,
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Subtitle
                      const Text(
                        'Immediate Action, Smarter rescue',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF7B7B7B),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  // Spinner + footer pinned to bottom
                  const Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CupertinoActivityIndicator(
                          radius: 13,
                          color: Colors.white60,
                        ),
                        SizedBox(height: 20),
                        Text(
                          '© 2026 CIC Graduation Project',
                          style: TextStyle(
                            color: Color(0xFFA0A0A0),
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 16),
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

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF95250B).withOpacity(0.18)
      ..strokeWidth = 0.6
      ..style = PaintingStyle.stroke;

    const spacing = 28.0;

    // Vertical lines
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Horizontal lines
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}