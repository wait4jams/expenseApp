import 'package:expense_app/app_const/app_const.dart';
import 'package:expense_app/databases/dbHelper.dart';
import 'package:expense_app/models/filter_expense_model.dart';
import 'package:intl/intl.dart';

import '../models/category_model.dart';
import '../models/expense_model.dart';

class ExpenseRepository{
  DBHelper dbHelper;
  ExpenseRepository({required this.dbHelper});

  addExpense({required ExpenseModel expense})async{
   return await dbHelper.addExpense(expense: expense);
  }

Future<List<FilterExpenseModel>>fetchAllExpenses({int filterType=1,int?expType})async{
  List<ExpenseModel>allExp=await dbHelper.fetchAllExpenses(type: expType);
  return filterExpense(allExp: allExp,filterType: filterType);
  }
  List<FilterExpenseModel> filterExpense({required List<ExpenseModel> allExp, int filterType = 1}) {
    DateFormat df = DateFormat.yMMMEd();

    if (filterType == 1) {
      df = DateFormat.yMMMEd();
    } else if (filterType == 2) {
      df = DateFormat.yMMMM();
    } else if (filterType == 3) {
      df = DateFormat.y();
    } else if (filterType == 4) {
      Map<String, List<ExpenseModel>> categoryMap = {};

      for (ExpenseModel eachExp in allExp) {
        final category = AppConst.mCategories.firstWhere(
              (cat) => cat.id == eachExp.categoryId,
          orElse: () => CategoryModel(id: 0, name: "Unknown", imgPath: ""),
        );

        String categoryTitle = category.name;

        if (!categoryMap.containsKey(categoryTitle)) {
          categoryMap[categoryTitle] = [];
        }
        categoryMap[categoryTitle]!.add(eachExp);
      }

      List<FilterExpenseModel> categoryFilteredList = [];

      categoryMap.forEach((categoryName, expenseList) {
        num totalAmount = 0;

        for (var expense in expenseList) {
          if (expense.expenseType == 1) {
            totalAmount -= expense.amount;
          } else {
            totalAmount += expense.amount;
          }
        }

        categoryFilteredList.add(FilterExpenseModel(
          title: categoryName,
          totalAmount: totalAmount,
          expenseList: expenseList,
        ));
      });

      return categoryFilteredList;
    }
    List<FilterExpenseModel> mFilteredExp = [];
    List<String> uniqueDates = [];

    for (ExpenseModel eachExp in allExp) {
      String eachDate = df.format(
        DateTime.fromMillisecondsSinceEpoch(int.parse(eachExp.createdAt)),
      );
      if (!uniqueDates.contains(eachDate)) {
        uniqueDates.add(eachDate);
      }
    }

    for (String eachDate in uniqueDates) {
      num allAmt = 0;
      List<ExpenseModel> totalExp = [];

      for (ExpenseModel eachExp in allExp) {
        String eachExpDate = df.format(
          DateTime.fromMillisecondsSinceEpoch(int.parse(eachExp.createdAt)),
        );

        if (eachExpDate == eachDate) {
          totalExp.add(eachExp);
          if (eachExp.expenseType == 1) {
            allAmt -= eachExp.amount;
          } else {
            allAmt += eachExp.amount;
          }
        }
      }

      mFilteredExp.add(FilterExpenseModel(
        title: eachDate,
        totalAmount: allAmt,
        expenseList: totalExp,
      ));
    }

    return mFilteredExp;
  }


///update
///delete


}