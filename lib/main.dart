import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:techtitans/Service/user_service.dart';
import 'package:techtitans/screen/adminscreen.dart';
import 'package:techtitans/screen/athlete_login.dart';
import 'package:techtitans/screen/leaderboard.dart';
import 'package:techtitans/screen/loginscreen.dart';
import 'package:techtitans/screen/profile.dart';
import 'package:techtitans/screen/scorecard.dart';
import 'package:techtitans/screen/splash_screen.dart';
import 'package:techtitans/screen/tabs.dart';
import 'package:techtitans/screen/training_tips.dart';
import 'package:techtitans/screen/uploadperformance.dart';
import 'package:techtitans/screen/user_home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('token');
  runApp(MyApp(token: token));

  print("token in main.dart:$token");
}

class MyApp extends StatelessWidget {
  final String? token;
  const MyApp({super.key, this.token});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
     
      initialRoute:   "/",

      routes: {
        "/": (context) =>SplashScreen(),
        "/tabs":(context) => Tabs(),
       "/user_home": (context) => UserHome(),
       "/training_tips": (context) => TrainingTips(),
       "/score_card":(context) => PerformanceScorecard(),
       "/user_profile" :(context) => ProfileScreen(),
       "/upload_performance" :(context) => UploadPerformanceScreenFull(),
       "/leaderboard_screen" :(context) => LeaderboardScreen(),
       "/login_screen" :(context) => LoginScreen(),
       //"/admin_screen" :(context) => AdminScreen(),
       "/athlete_login" :(context) => AthleteLogin(),

      },
    );
  }
}

class AppInitializer extends StatelessWidget {
  const AppInitializer({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if user is logged in
    if (UserService.isLoggedIn) {
      return const ProfileScreen(); // Show profile if logged in
    } else {
      return const LoginScreen(); // Show login if not logged in
    }
  }
}

