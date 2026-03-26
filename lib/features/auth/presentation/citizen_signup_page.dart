import 'package:flutter/material.dart';
import 'citizen_login_page.dart';
import '../../home/presentation/home_page.dart';

class CitizenSignUpPage extends StatefulWidget {
  const CitizenSignUpPage({super.key});

  @override
  State<CitizenSignUpPage> createState() => _CitizenSignUpPageState();
}

class _CitizenSignUpPageState extends State<CitizenSignUpPage> {
  final _mobileController     = TextEditingController();
  final _nationalIdController = TextEditingController();
  final _passwordController   = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _mobileController.dispose();
    _nationalIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const fillColor = Color(0xFF2C0D13);
    const hintGrey  = Color(0xFF858484);
    const buttonRed = Color(0xFF932725);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.3),
            radius: 1.1,
            colors: [Color(0xFF3A1010), Color(0xFF120606)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 24),

                    /// Logo
                    SizedBox(
                      width: 200,
                      height: 280,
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

                    const SizedBox(height: 0),

                    /// Title
                    const Text(
                      'Citizen SignUp',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 32),

                    /// Mobile Number
                    _buildTextField(
                      controller: _mobileController,
                      hint: 'Mobile Number',
                      hintGrey: hintGrey,
                      fillColor: fillColor,
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 22),

                    /// National ID
                    _buildTextField(
                      controller: _nationalIdController,
                      hint: 'National ID',
                      hintGrey: hintGrey,
                      fillColor: fillColor,
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 22),

                    /// Password
                    _buildTextField(
                      controller: _passwordController,
                      hint: 'Password',
                      hintGrey: hintGrey,
                      fillColor: fillColor,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        icon: Icon(
                          _obscurePassword ? Icons.visibility_off : Icons.visibility,
                          color: Colors.white54,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    /// Access System button
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonRed,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const HomePage()),
                          );
                        },
                        child: const Text(
                          'Access System',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// Forgot password
                    Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.55),
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// Login line
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Have account? ',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 14,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => CitizenLoginPage()),
                            );
                          },
                          child: const Text(
                            'login',
                            style: TextStyle(
                              color: Colors.white,
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required Color hintGrey,
    required Color fillColor,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return SizedBox(
      width: 340,
      height: 62,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: hintGrey),
          filled: true,
          fillColor: const Color(0xFF3D3838),
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(21),
            borderSide: const BorderSide(color: Color(0xFFA0A0A0), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(21),
            borderSide: const BorderSide(color: Color(0xFFA0A0A0), width: 1.5),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(21),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}