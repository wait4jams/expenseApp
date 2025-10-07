import 'package:expense_app/app_routes/app_routes.dart';
import 'package:expense_app/screens/home_page.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      child: Column(
        children: [
          SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/logo.jpg",height: 50,width: 50,fit: BoxFit.cover,),
              Text("Monety",style: TextStyle(
                  fontSize: 18,color: Colors.black,fontFamily: "Bold",fontWeight: FontWeight.w900,
                  letterSpacing: 1.5
              ),)
            ],
          ),
          SizedBox(height: 35,),
          Center(child:  Image.asset("assets/images/onBoarding.png",height: 380,width: 350,fit: BoxFit.cover,),),
          SizedBox(height: 25,),
          Text("Easy way to monitor\n your expense",
            style: TextStyle(
              fontSize: 30,color: Colors.black,
              fontFamily: "Regular",
              fontWeight: FontWeight.w900,

            ),
            textAlign:TextAlign.center,
          ),
          SizedBox(height: 20,),
          Text("Safe your future by managing your \nexpense right now",
            style: TextStyle(
              fontSize: 17,color: Colors.grey,
              fontFamily: "Regular",
              fontWeight: FontWeight.w600,

            ),
            textAlign:TextAlign.center,
          ),
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: Alignment.topRight,
            child:  GestureDetector(
              onTap: (){
                Navigator.pushReplacementNamed(context,AppRoutes.DASHBOARD_SCREEN);
              },
              child: Container(
                margin: EdgeInsets.only(right: 20),
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                    color: Colors.pinkAccent,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Icon(Icons.arrow_forward_sharp,color: Colors.white,),
              ),
            )
          )
        ],
      ),)
    );
  }
}
