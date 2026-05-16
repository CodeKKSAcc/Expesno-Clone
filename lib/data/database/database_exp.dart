

import 'dart:io';

import 'package:expenso_clone/data/models/expense_model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseExpenso {

  DatabaseExpenso._();

  static DatabaseExpenso getOnlyInstance(){
    return DatabaseExpenso._();
  }

  Database? myDb;

  static String db_name = "expensoDb.db";

  static final String user_table = "users";
  static final String column_user_id = "u_id";
  static final String column_user_name = "u_name";
  static final String column_user_email = "u_id";
  static final String column_user_password = "u_id";
  static final String column_user_mob_no = "u_mob_no";
  static final String column_user_created_at = "u_created_at";
  static final String column_user_budget = "u_budget";
  static final String column_user_balance = "u_id";


  static String expense_table = "expenses";
  static final column_expense_id = "e_id";
  static final column_expense_title = "e_title";
  static final column_expense_remark = "e_remark";
  static final column_expense_category_id = "e_category_id";
  static final column_expense_type = "e_type";// 0-> Debit, 1-> Credit
  static final column_expense_amount = "e_amount";
  static final column_expense_created_at = "e_created_at";


  Future<Database> openDb() async{
    myDb = myDb ?? await initDb();
    //myDb ??= await initDb();
    return myDb ! ;
  }

  Future<Database> initDb() async{
    Directory appDir = await getApplicationDocumentsDirectory();
    String path = join(appDir.path, db_name);

    return await openDatabase(path, version: 1, onCreate: (database, version){
      database.execute("create table $user_table ("
          "$column_user_id integer primary key autoincrement,"
          "$column_user_name text,"
          "$column_user_email text,"
          "$column_user_password text,"
          "$column_user_mob_no text,"
          "$column_user_created_at text,"
          "$column_user_budget real,"
          "$column_user_balance real)");

      database.execute("create table $expense_table("
          "$column_expense_id integer primary key autoincrement,"
          "$column_user_id integer,"
          "$column_expense_title text,"
          "$column_expense_remark text,"
          "$column_expense_category_id integer,"
          "$column_expense_amount real,"
          "$column_expense_type integer,"
          "$column_expense_created_at text)");
    });
  }

  // User operations
  void createUser(){}

  void authenticateUser(){}


  // Expense operations
  Future<bool> addExpense({required ExpenseModel expModel}) async{

    Database dbReference = await initDb();
    int rowsEff = await dbReference.insert(expense_table, expModel.toExpMap());

    return rowsEff > 0;
  }

  Future<List<ExpenseModel>> fetchAllExpenses() async{
    Database dbReference = await initDb();

    List<Map<String, dynamic>> myData = await dbReference.query(expense_table);
    List<ExpenseModel> myExp = [];

    for(Map<String, dynamic> mapData in myData){
      myExp.add(ExpenseModel.toExpModel(mapData));
    }

    return myExp;
  }

}