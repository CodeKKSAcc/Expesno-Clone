import 'package:expenso_clone/data/models/expense_model.dart';

abstract class ExpenseState {}

class ExpenseInitialState extends ExpenseState{}

class ExpenseLoadingState extends ExpenseState{}

class ExpenseLoadedState extends ExpenseState{
  List<ExpenseModel> allModel;
  ExpenseLoadedState({required this.allModel});
}

class ExpenseErrorState extends ExpenseState{
  String errorMsg;
  ExpenseErrorState({required this.errorMsg});
}
