import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  void _navigateToLogin() async {
    // Wait 2.5 seconds then go to login page
    await Future.delayed(const Duration(milliseconds: 3500));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Empty top space
          const SizedBox(),

          // Center — Logo + Wordmark
          Column(
            children: [
              // Instagram camera icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      Color(0xFFf09433),
                      Color(0xFFe6683c),
                      Color(0xFFdc2743),
                      Color(0xFFcc2366),
                      Color(0xFFbc1888),
                    ],
                  ),
                ),
                child: Center(
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Instagram wordmark (italic serif style)
              Center(
                child: const Text(
                  'Instagram',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 42,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF262626),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),

          // Bottom — Meta branding
          Padding(
            padding: const EdgeInsets.only(bottom: 36),
            child: Center(
              child: Column(
                children: [
                  const Text(
                    'from',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8e8e8e),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Meta',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0866FF),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}