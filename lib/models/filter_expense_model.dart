import 'expense_model.dart';

class FilterExpenseModel {
  String title;
  num totalAmount;
  List<ExpenseModel> expenseList;
  FilterExpenseModel({required this.title,
    required this.totalAmount,
    required this.expenseList});
}