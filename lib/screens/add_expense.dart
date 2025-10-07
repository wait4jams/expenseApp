import 'package:expense_app/app_const/app_const.dart';
import 'package:expense_app/bloc/expense_state.dart';
import 'package:expense_app/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/expense_bloc.dart';
import '../bloc/expense_event.dart';
import '../models/expense_model.dart';
import '../utlis/ui_helper.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController amtController = TextEditingController();
  int selectedCateIndex=-1;
  DateTime?selectedDate;
  DateFormat dateFormat = DateFormat.yMMMEd();
  List<String>expTypes=["debit","credit"];
  String selectedExpType="debit";
  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            ///title
            TextField(
              controller: titleController,
              decoration: UIHelper.getInputDecoration(
                labelTxt: "Title",
                hintTxt: "Enter your title here..",
                icon: Icons.title,
              ),
            ),
            SizedBox(height: 11),

            ///description
            TextField(
              controller: descController,
              decoration: UIHelper.getInputDecoration(
                labelTxt: "Description",
                hintTxt: "Enter your description here..",
                icon: Icons.description,
              ),
            ),
            SizedBox(height: 11),

            ///amount
            TextField(
                controller: amtController,
                decoration: UIHelper.getInputDecoration(
                  labelTxt: "Amount",
                  hintTxt: "Enter your amount here..",
                  icon: Icons.money,
                )
            ),
            SizedBox(height: 11),
          StatefulBuilder(builder: (context,ss){
            return   OutlinedButton(
                style: OutlinedButton.styleFrom(
                    side: BorderSide(
                        color: Colors.purple
                    ),
                    minimumSize: Size(double.infinity, 55),
                    maximumSize: Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),

                    )
                ),
                onPressed: (){
                  showModalBottomSheet(context: context, builder:(context){
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: GridView.builder(
                        // shrinkWrap: true,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                          itemCount: AppConst.mCategories.length,
                          itemBuilder: (context,index){
                            CategoryModel eachCategory =AppConst.mCategories[index];
                            return InkWell(
                              onTap: (){
                                selectedCateIndex=index;
                                ss((){});
                                Navigator.pop(context);
                              },
                              child:  Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset("${eachCategory.imgPath}",height: 50,width: 50,fit: BoxFit.cover,),
                                  SizedBox(height: 11),
                                  Text(" ${eachCategory.name}")
                                ],
                              ),
                            );


                          }),
                    );
                  });
                },
                child:selectedCateIndex==-1?Text("Select Category"):Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   Padding(padding: EdgeInsets.all(8),child: Image.asset("${AppConst.mCategories[selectedCateIndex].imgPath}",),),
                    Text(" -${AppConst.mCategories[selectedCateIndex].name}")
                  ],
                ));
          }),
            SizedBox(height: 11),
            StatefulBuilder(builder: (context,ss){
              return   OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      side: BorderSide(
                          color: Colors.purple
                      ),
                      minimumSize: Size(double.infinity, 55),
                      maximumSize: Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),

                      )
                  ),
                  onPressed: ()async{
                    selectedDate=await showDatePicker(context: context, firstDate:DateTime.now().subtract(Duration(days: 366)),
                        lastDate:DateTime.now());
                    ss((){});
                  },
                  child:Text(dateFormat.format(selectedDate??DateTime.now())));
            }),
            SizedBox(height: 11),
            // StatefulBuilder(builder: (context,ss){
            //   return Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceAround,
            //     children:expTypes.map((elem){
            //       return RadioMenuButton(value: elem, groupValue:selectedExpType,
            //           onChanged:(value){
            //             selectedExpType=value!;
            //             ss((){});
            //           }, child:Text("${elem}"));
            //     }).toList(),
            //   );
            // }),
            // SizedBox(height: 11,),
           ///

            DropdownMenu(
                width: double.infinity,
                label: Text("Type"),
                inputDecorationTheme: InputDecorationTheme(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.purple, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.purple, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.purple, width: 2),
                  ),
                ),
                initialSelection: selectedExpType,
                onSelected: (value){
                  selectedExpType=value!;
                },
                dropdownMenuEntries: expTypes.map((e) {
                  return DropdownMenuEntry(value: e, label: e);
                }).toList()),

            SizedBox(height: 11),

            SizedBox(
              width: double.infinity,
              height: 53,
              child: BlocConsumer<ExpenseBloc, ExpenseState>(
                  listener: (_, state){

                    if(state is ExpenseLoading){
                      isLoading = true;
                    }

                    if(state is ExpenseLoaded){
                      isLoading = false;
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Expense Added"), backgroundColor: Colors.green,));
                    }

                    if(state is ExpenseError){
                      isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMsg), backgroundColor: Colors.red,));
                    }

                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.pink.shade200,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        ExpenseModel myExp = ExpenseModel(
                            title: titleController.text,
                            desc: descController.text,
                            amount:double.parse(amtController.text),
                            balance: 0,
                            createdAt: (selectedDate ?? DateTime.now()).millisecondsSinceEpoch.toString(),
                            categoryId: AppConst.mCategories[selectedCateIndex].id,
                            expenseType: selectedExpType=="Debit" ? 1 : 2);

                        context.read<ExpenseBloc>().add(AddExpenseEvent(expense:myExp));
                      },
                      child: isLoading ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Colors.white,),
                          SizedBox(width: 11,),
                          Text("Adding, Please Wait...")
                        ],
                      ) : Text('Add Expense'),
                    );
                  }
              ),
            )
            
            // DropdownMenu(
            //   initialSelection: selectedExpType,
            //     dropdownMenuEntries: expTypes.map((e){
            //   return DropdownMenuEntry(label:e,value: e);
            // }).toList())

            ///category
            ///date
            ///type
          ],
        ),
      ),
    );
  }
}
