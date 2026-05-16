import 'package:expenso_clone/data/database/database_exp.dart';

class ExpenseModel {
  int? eId;
  int uId, eCreatedAt, eCategoryId, eType;
  String eTitle, eRemark;
  double amount;

  ExpenseModel({
    this.eId,
    required this.uId,
    required this.eTitle,
    required this.eRemark,
    required this.eCategoryId,
    required this.eType,
    required this.amount,
    required this.eCreatedAt,
  });

  // From Map to Model
  factory ExpenseModel.toExpModel(Map<String, dynamic> myMap) {
    return ExpenseModel(
        eId: myMap[DatabaseExpenso.column_expense_id],
        uId: myMap[DatabaseExpenso.column_user_id],
        eTitle: myMap[DatabaseExpenso.column_expense_title],
        eRemark: myMap[DatabaseExpenso.column_expense_remark],
        eCategoryId: myMap[DatabaseExpenso.column_expense_category_id],
        eType: myMap[DatabaseExpenso.column_expense_type],
        amount: myMap[DatabaseExpenso.column_expense_amount],
        eCreatedAt: int.parse(myMap[DatabaseExpenso.column_expense_created_at]));
  }

  // From Model to Map
  toExpMap() {
    return {
      DatabaseExpenso.column_user_id: uId,
      DatabaseExpenso.column_expense_title: eTitle,
      DatabaseExpenso.column_expense_remark: eRemark,
      DatabaseExpenso.column_expense_category_id: eCategoryId,
      DatabaseExpenso.column_expense_type: eType,
      DatabaseExpenso.column_expense_amount: amount,
      DatabaseExpenso.column_expense_created_at: eCreatedAt.toString()
    };
  }
}
