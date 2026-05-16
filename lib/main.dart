import 'package:expenso_clone/data/database/database_exp.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_bloc.dart';
import 'package:expenso_clone/utility/app_constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => ExpenseBloc(myDb: DatabaseExpenso.getOnlyInstance()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.dashboard_page,
      routes: AppRoutes.pageRoutes,
    );
  }
}
