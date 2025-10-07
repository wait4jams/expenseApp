import 'package:expense_app/app_routes/app_routes.dart';
import 'package:expense_app/bloc/user_bloc.dart';
import 'package:expense_app/databases/dbHelper.dart';
import 'package:expense_app/repo/expense_repo.dart';
import 'package:expense_app/repo/user_repo.dart';
import 'package:expense_app/screens/home_page.dart';
import 'package:expense_app/screens/splashScreen.dart';
import 'package:expense_app/screens/statistic_page.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/expense_bloc.dart';

void main(){
  runApp(    MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => UserBloc(
          userRepo: UserRepository(dbHelper: DBHelper.getInstance()),
        ),
      ),
      BlocProvider(
        create: (context) => ExpenseBloc(
          expenseRepository: ExpenseRepository(
            dbHelper: DBHelper.getInstance(),
          ),
        ),
      ),
    ],
    child: const MyApp(),
  ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     initialRoute: AppRoutes.SPLASH_SCREEN,
      routes: AppRoutes.getRoutes(),
      debugShowCheckedModeBanner: false,
    );
  }
}
