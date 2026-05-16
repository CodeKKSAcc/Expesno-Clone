import 'package:expenso_clone/user_interface/pages/add_expense/add_expense_page.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_bloc.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_event.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/chart_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/home_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/notification_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/user_info_page.dart';
import 'package:expenso_clone/utility/app_constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  List<Widget> pages = [
    HomePage(),
    ChartPage(),
    AddExpensePage(),
    NotificationPage(),
    UserInfoPage()
  ];

  int selectedPage = 0;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ExpenseBloc>().add(FetchExpenseEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: pages[selectedPage],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedPage,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          onTap: (index){
          selectedPage = index;
          if(selectedPage == 2){
            Navigator.pushNamed(context, AppRoutes.add_expense_page);
          }
          setState(() {

          });
          },
          fixedColor: Colors.black45,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black45,size: 21,), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart,color: Colors.black45,size: 21,), label: ""),
            BottomNavigationBarItem(icon: Container(height: 60, width: 60,color: Colors.blue,child: Icon(Icons.add, color: Colors.white,),), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.notifications,color: Colors.black45,size: 21,), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.person,color: Colors.black45,size: 21,), label: ""),
          ]
      ),
    );
  }
}
