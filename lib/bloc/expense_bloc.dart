import 'package:expense_app/models/expense_model.dart';
import 'package:expense_app/models/filter_expense_model.dart';
import 'package:expense_app/repo/expense_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseRepository expenseRepository;
  ExpenseBloc({required this.expenseRepository}) : super(ExpenseInitial()) {
    on<AddExpenseEvent>((event, emit) async {
      emit(ExpenseLoading());
      var result = await expenseRepository.addExpense(expense: event.expense);
      if(result){
        List<FilterExpenseModel>allExp=await expenseRepository.fetchAllExpenses(filterType:event.filterType);
        emit(ExpenseLoaded(allExp: allExp));
      }else{
        emit(ExpenseError(errorMsg: 'Something went wrong'));
      }
    });
    on<FetchExpenseEvent>((event, emit) async {
      emit(ExpenseLoading());
      List<FilterExpenseModel>allExp=await expenseRepository.fetchAllExpenses(filterType: event.filterType,expType: event.expType);
      emit(ExpenseLoaded(allExp: allExp));
    });
  }
}