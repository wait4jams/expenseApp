import 'package:expense_app/databases/dbHelper.dart';

class ExpenseModel{
  int?eid;
  String title;
  String desc;
  String createdAt;
  int categoryId;
  int expenseType;
  int?uid;
  double amount;
  double balance;

  ExpenseModel({this.eid,
    required this.title,
    required this.desc,
    required this.createdAt,
    required this.amount,
    required this.balance,
    required this.categoryId,
    required this.expenseType,
    this.uid});
  factory ExpenseModel.fromMap(Map<String,dynamic>map){
    return ExpenseModel(
        title:map[DBHelper.COLUMN_EXPENSE_TITLE],
        desc: map[DBHelper.COLUMN_EXPENSE_DESC],
        createdAt: map[DBHelper.COLUMN_EXPENSE_CREATED_AT],
        amount: map[DBHelper.COLUMN_EXPENSE_AMOUNT],
        balance: map[DBHelper.COLUMN_EXPENSE_BALANCE],
        categoryId: map[DBHelper.COLUMN_EXPENSE_CATEGORY_ID],
        expenseType:map[DBHelper.COLUMN_EXPENSE_EXPENSE_TYPE],
        uid:map[DBHelper.COLUMN_USER_ID]);
  }
  Map<String,dynamic>toMap()=>{
    DBHelper.COLUMN_USER_ID:uid,
    DBHelper.COLUMN_EXPENSE_EXPENSE_TYPE:expenseType,
    DBHelper.COLUMN_EXPENSE_CATEGORY_ID:categoryId,
    DBHelper.COLUMN_EXPENSE_BALANCE:balance,
    DBHelper.COLUMN_EXPENSE_AMOUNT:amount,
    DBHelper.COLUMN_EXPENSE_CREATED_AT:createdAt,
    DBHelper.COLUMN_EXPENSE_DESC:desc,
    DBHelper.COLUMN_EXPENSE_TITLE:title
  };
}


///eid(int, pk, auto)
///uid(int)
///title(text)
///description(text)
///amount(real)
///balance(real)
///createdAt(text)
///categoryId(int)
///expenseType(int) 1-> debit, 2-> credit