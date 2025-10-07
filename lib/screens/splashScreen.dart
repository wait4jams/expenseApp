import 'package:expense_app/app_const/app_const.dart';
import 'package:expense_app/app_routes/app_routes.dart';
import 'package:expense_app/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), ()async {
      String nextScreen=AppRoutes.LOGIN_SCREEN;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userId = prefs.getString(AppConst.prefUserIdKey)??"";
      if(userId.isNotEmpty){
        nextScreen=AppRoutes.DASHBOARD_SCREEN;
      }
     Navigator.pushReplacementNamed(context, nextScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF43C6AC), Color(0xFF191654)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Text(
            "Expense",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
