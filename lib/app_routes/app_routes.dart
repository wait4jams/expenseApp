import 'package:expense_app/screens/home_page.dart';
import 'package:expense_app/screens/login_page.dart';
import 'package:expense_app/screens/onBoarding_page.dart';
import 'package:expense_app/screens/signup_page.dart';
import 'package:expense_app/screens/splashScreen.dart';
import 'package:expense_app/screens/statistic_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:path/path.dart';

import '../screens/add_expense.dart';
import '../screens/dash_board.dart';

class AppRoutes{
  static const String SPLASH_SCREEN="/SplashScreen";
  static const String ONBOARDING_SCREEN="/OnBoardingScreen";
  static const String DASHBOARD_SCREEN="/DashBOARD_SCREEN";
  static const String ADD_EXPENSE_SCREEN="/AddExpenseScreen";
  static const String LOGIN_SCREEN="/LoginScreen";
  static const String SIGNUP_SCREEN="/SignupScreen";
  static const String HOME_SCREEN="/HomePage";
  static const String STATISTIC_SCREEN="/StatisticPage";

  static Map<String,WidgetBuilder> getRoutes()=>{
    SPLASH_SCREEN:(context)=>SplashScreen(),
    LOGIN_SCREEN:(context)=>LoginScreen(),
    SIGNUP_SCREEN:(context)=>SignupScreen(),
    ONBOARDING_SCREEN:(context)=>OnBoardingScreen(),
    ADD_EXPENSE_SCREEN:(context)=>AddExpenseScreen(),
    DASHBOARD_SCREEN:(context)=>DashBoardScreen(),
    HOME_SCREEN:(context)=>HomePage(),
    STATISTIC_SCREEN:(context)=>StatisticPage(),
  };
}