import 'package:expense_app/models/filter_expense_model.dart';

import '../models/expense_model.dart';

abstract class ExpenseState{}
class ExpenseInitial extends ExpenseState{}
class ExpenseLoading extends ExpenseState{}
class ExpenseLoaded extends ExpenseState{
  List<FilterExpenseModel>allExp;
  ExpenseLoaded({required this.allExp});
}
class ExpenseError extends ExpenseState{
  String errorMsg;
  ExpenseError({required this.errorMsg});
}