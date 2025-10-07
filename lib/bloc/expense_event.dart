import '../models/expense_model.dart';

abstract class ExpenseEvent{}
class AddExpenseEvent extends ExpenseEvent{
  ExpenseModel expense;
  int filterType;
  AddExpenseEvent({required this.expense,this.filterType=1});
}
class FetchExpenseEvent extends ExpenseEvent{
  int filterType;
  int?expType;
  FetchExpenseEvent({this.filterType=1,this.expType});
}