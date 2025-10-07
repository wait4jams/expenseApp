import 'dart:math';

import 'package:expense_app/bloc/expense_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app_const/app_const.dart';
import '../app_routes/app_routes.dart';
import '../bloc/expense_bloc.dart';
import '../bloc/expense_state.dart';
import '../models/expense_model.dart';
import '../models/filter_expense_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    context.read<ExpenseBloc>().add(FetchExpenseEvent());
    // TODO: implement initState
    super.initState();
  }
  bool isLoading=false;
  int filterTypeValue=1;
  List<String>mFilter=["DateWise","MonthWise","YearWise","Category"];
  String selectedFilterTyp="DateWise";
  List<String>options=["all","expense","income"];
  int selectedOptionIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Row with logo
            Row(
              children: [
                Image.asset(
                  "assets/images/logo-transparent.png",
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 8), // optional spacing
                const Text(
                  "Monety",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontFamily: "Bold",
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                IconButton(onPressed:(){
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Logout"),
                      content: const Text("Are you sure you want to logout?"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            // Do logout logic here
                            Navigator.pushReplacementNamed(context, AppRoutes.LOGIN_SCREEN);
                          },
                          child: const Text("Logout"),
                        ),
                      ],
                    ),
                  );

                }, icon:Icon(Icons.logout,color: Colors.red,))
                // const Icon(
                //   Icons.search,
                //   size: 35,
                // ),
              ],
            ),
            const SizedBox(height: 10),
            // ListTile with aligned profile image
            ListTile(
              contentPadding: const EdgeInsets.only(left: 0, right: 0),
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: Colors.yellow,
                child: Image.asset(
                  "assets/images/pers.png",
                  height: 40,
                  width: 40,
                  fit: BoxFit.cover,
                ),
              ),
              title: const Text(
                "James",
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: "Regular",
                  color: Colors.grey,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: const Text(
                "Vashundra Vihar colony",
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: "Regular",
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 11),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: Colors.blueAccent.withOpacity(.2),
                ),
                child:StatefulBuilder(builder:(context,ss){
                  return DropdownButton(
                      value: selectedFilterTyp,

                      items:mFilter.map((element){
                    return DropdownMenuItem(value:element,child:Text(element) );
                  }).toList(), onChanged:(value){
                        selectedFilterTyp=value??"DateWise";
                        if(selectedFilterTyp=="DateWise"){
                          filterTypeValue= 1;
                        } else if(selectedFilterTyp=="MonthWise"){
                          filterTypeValue = 2;
                        } else if(selectedFilterTyp=="YearWise"){
                          filterTypeValue = 3;
                        }else if(selectedFilterTyp=="Category"){
                          filterTypeValue=4;
                        }
                        context.read<ExpenseBloc>().add(FetchExpenseEvent(filterType:filterTypeValue ));
                        ss((){});
                        

                  });
                })
              ),
            ),
            SizedBox(height: 20,),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Card(
                  elevation: 3,
                  // shape: RoundedRectangleBorder(),
                  child: Container(
                      height:180,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Padding(padding: EdgeInsets.only(left: 20,top: 20,bottom: 20),

                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Expense total",style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontFamily: "Regular"
                            ),),
                            SizedBox(height: 10,),
                            Text("\$3,734",style: TextStyle(
                                fontSize: 40,
                                color: Colors.white,
                                fontFamily: "Bold",
                                fontWeight: FontWeight.normal,
                                letterSpacing: 2
                            ),),
                            SizedBox(height: 10,),

                            Row(
                              children: [
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal: 5,vertical: 3),
                                  decoration:BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      color: Colors.deepOrange
                                  ),
                                  child:  Text("+\$240",
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                        fontFamily: "Regular"
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10,),
                                Text("than last month",
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                      fontFamily: "Regular"
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),)
                  ),
                ),
                Positioned(
                    right: 0,
                    top: 35,
                    child: Image.asset("assets/images/expense.png",
                      width: 190,
                      fit: BoxFit.cover,))
              ],
            ),
            SizedBox(height: 20,),
         Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             Text("Expense List",
               style: TextStyle(
                   fontSize: 22,
                   color: Colors.black,
                   fontFamily: "Regular",
                   fontWeight: FontWeight.w900
               ),
             ),
             InkWell(
               onTap: (){
                 if(selectedOptionIndex<options.length-1){
                   selectedOptionIndex++;
                 }else{
                   selectedOptionIndex=0;
                 }
                 int ?expTye;
                 if(selectedOptionIndex==1){
                   expTye=1;
                 }
                 else if(selectedOptionIndex==2){
                   expTye=2;
                 }
                 context.read<ExpenseBloc>().add(FetchExpenseEvent(filterType:filterTypeValue,expType: expTye));
                 setState(() {

                 });
               },
               child: Text(options[selectedOptionIndex]),
             )
           ],
         ),
            SizedBox(height: 10,),
            Expanded(child:  BlocBuilder<ExpenseBloc,ExpenseState>(builder: (context,state){
              if(state is ExpenseLoading){
                return Center(child: CircularProgressIndicator(),);
              }else if(state is ExpenseLoaded){
                return state.allExp.isNotEmpty?ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: state.allExp.length,
                    itemBuilder: (context,index){
                      FilterExpenseModel eachFilterExp=state.allExp[index];
                      return Container(
                        padding: EdgeInsets.all(12),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.black26,width: 2),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("${eachFilterExp.title}"
                                  ,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,fontFamily: "Bold"),),
                                Text("${eachFilterExp.totalAmount}",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,fontFamily: "Bold"),)
                              ],
                            ),
                            Divider(
                              color: Colors.black26,
                              thickness: 2,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                itemCount: eachFilterExp.expenseList.length,
                                itemBuilder: (context, childIndex) {
                                  ExpenseModel expense=eachFilterExp.expenseList[childIndex];
                                  String imgPath=AppConst.mCategories.where((element) => element.id==expense.categoryId).toList()[0].imgPath;
                                  return    ListTile(
                                    // contentPadding: EdgeInsets.zero,
                                    leading: Container(
                                        height: 60,
                                        width: 60,
                                        decoration: BoxDecoration(
                                            color:Colors.primaries[Random().nextInt(Colors.primaries.length)].shade200,
                                            borderRadius: BorderRadius.circular(10)
                                        ),
                                        child: Padding(padding: EdgeInsets.all(5),
                                          child: Image.asset(imgPath),)
                                    ),
                                    title: Text(expense.title,  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),),
                                    subtitle: Text(expense.desc,  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),),
                                    trailing: Text("${expense.expenseType==1?"-":"+"}\$${expense.amount}",  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: expense.expenseType==1?Colors.redAccent:Colors.green,
                                    ),),
                                  );
                                }),


                          ],
                        ),
                      );
                    }):Center(child: Text("No Expenses"),);
              }else if(state is ExpenseError){
                return Center(child: Text(state.errorMsg),);
              }else{
                return Container();
              }
            }),)





          ],
        ),

      ),
    );
  }
}
