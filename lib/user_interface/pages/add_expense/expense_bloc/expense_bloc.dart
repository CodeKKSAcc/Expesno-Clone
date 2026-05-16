

import 'package:expenso_clone/data/database/database_exp.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_event.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState>{

  DatabaseExpenso myDb;

  ExpenseBloc({required this.myDb}) : super(ExpenseInitialState()){

    on<AddExpenseEvent>((event, emit) async{

      emit(ExpenseLoadingState());

      bool isAdded = await myDb.addExpense(expModel: event.newExp);

      if(isAdded){
        emit(ExpenseLoadedState(allModel: await myDb.fetchAllExpenses()));
      }
    });

    on<FetchExpenseEvent>((event, emit) async{

      emit(ExpenseLoadingState());

      emit(ExpenseLoadedState(allModel: await myDb.fetchAllExpenses()));

    });

  }
}