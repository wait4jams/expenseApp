import 'package:expense_app/app_routes/app_routes.dart';
import 'package:expense_app/screens/home_page.dart';
import 'package:expense_app/screens/statistic_page.dart';
import 'package:flutter/material.dart';

import 'add_expense.dart';

class DashBoardScreen extends StatefulWidget {


  @override
  State<DashBoardScreen> createState() => _State();
}

class _State extends State<DashBoardScreen> {
  int selectedIndex = 0;
  List<Widget>mWidgets=[
    HomePage(),
    StatisticPage(),
    AddExpenseScreen(),
    Scaffold(),
    Scaffold()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:mWidgets[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
          onTap: (index){
          if(index==2){
            Navigator.pushNamed(context, AppRoutes.ADD_EXPENSE_SCREEN);
          }else{
            selectedIndex=index;
            setState(() {

            });
          }
          },

          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined, color: Colors.black26,),
                label: "Home",
                activeIcon: Icon(Icons.home, color: Colors.pink.shade200,)),
            BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_outlined, color: Colors.black26,),
                label: "Stats",
                activeIcon: Icon(
                  Icons.bar_chart_outlined, color: Colors.pink.shade200,)),
            BottomNavigationBarItem(
                icon: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    color: Colors.pink.shade200,
                  ),
                  child: Center(
                    child: Icon(Icons.add, color: Colors.white,),
                  ),
                ), label: "Add"),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined, color: Colors.black26,),
              label: "Notifications",
              activeIcon: Icon(
                Icons.notifications_sharp, color: Colors.pink.shade200,),),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined, color: Colors.black26,),
              label: "Profile",
              activeIcon: Icon(
                Icons.account_circle_rounded, color: Colors.pink.shade200,),
            ),
          ]
      ),
    );
  }
}
