import 'package:flutter/material.dart';
import 'package:univdz/screens/library/new_library.dart';
import 'package:univdz/screens/login/login_page.dart';
import 'package:univdz/screens/profile/profile.dart';
import 'package:univdz/screens/signup/otp.dart';
import 'package:univdz/screens/signup/signup.dart';
import 'package:univdz/screens/splash_screen/splash_screen.dart';
import 'package:univdz/theme.dart';

void main() {
  runApp(
    MaterialApp(
      home: SplashScreen(),
      routes: {
        '/login': (context) => LoginPage(),
        '/signup': (context) => Signup(),
        '/otp': (context) => OTPAuth(),
        '/profile': (context) => Profile(),
        '/library': (context) => NewLibrary(),
      },
      debugShowCheckedModeBanner: false,
    ),
  );
}
