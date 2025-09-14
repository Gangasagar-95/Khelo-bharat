import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:techtitans/screen/loginscreen.dart';
import 'package:techtitans/screen/tabs.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Color constants
  static const Color backgroundColor = Color(0xFF0D0D0D);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color accentCyan = Color(0xFF00E5FF);
  static const Color trophyColor = Color(0xFFFFD700);

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      checkLogin();
    });
  }

  Future<void> checkLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('token') ?? '';

    if (!mounted) return; // Prevent navigation if widget is disposed

    if (token.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Tabs()), // Replace with your Tabs screen
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()), // Replace with your Login screen
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCircularTrophyWidget(),
            const SizedBox(height: 40),
            _buildAppTitle(),
            const SizedBox(height: 16),
            _buildTagline(),
            const SizedBox(height: 80),
            _buildLoadingIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _buildCircularTrophyWidget() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            accentCyan.withOpacity(0.3),
            accentCyan.withOpacity(0.1),
            Colors.transparent,
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: accentCyan.withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
          border: Border.all(color: accentCyan.withOpacity(0.5), width: 2),
        ),
        child: Icon(Icons.emoji_events, size: 50, color: trophyColor),
      ),
    );
  }

  Widget _buildAppTitle() {
    return Text(
      "TalentScout",
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textPrimary,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildTagline() {
    return Text(
      "Where Hidden Talent Meets Opportunity",
      style: TextStyle(
        fontSize: 16,
        color: textSecondary,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 40,
      height: 40,
      child: CircularProgressIndicator(
        strokeWidth: 3,
        valueColor: AlwaysStoppedAnimation<Color>(accentCyan),
        backgroundColor: textSecondary,
      ),
    );
  }
}
