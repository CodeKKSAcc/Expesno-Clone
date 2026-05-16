

import 'package:expenso_clone/user_interface/pages/add_expense/add_expense_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/chart_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/dashboard_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/home_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/notification_page.dart';
import 'package:expenso_clone/user_interface/pages/dashboard_pages/user_info_page.dart';
import 'package:flutter/cupertino.dart';

class AppRoutes {

  static String dashboard_page = "dashboard";
  static String home_page = "home";
  static String chart_page = "chart";
  static String add_expense_page = "add_expense";
  static String notification_page = "notification";
  static String user_info_page = "user_information";

  static Map<String, WidgetBuilder> pageRoutes = {
    dashboard_page : (context)=> DashboardPage(),
    home_page : (context)=> HomePage(),
    chart_page : (context)=> ChartPage(),
    add_expense_page : (context)=> AddExpensePage(),
    notification_page : (context)=> NotificationPage(),
    user_info_page : (context)=> UserInfoPage(),
  };
}