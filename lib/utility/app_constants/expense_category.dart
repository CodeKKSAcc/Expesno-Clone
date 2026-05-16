import 'package:flutter/material.dart';

import 'package:expenso_clone/data/models/category_mode.dart';

class ExpenseCategory {
  static List<CategoryModel> expCategory = [
    CategoryModel(
      catId: 1,
      imagePath: "assets/images/electricity_bill.png",
      description: "Electricity-Bill",
      bgColor: Colors.indigo,
    ),
    CategoryModel(
      catId: 2,
      imagePath: "assets/images/fast-food.png",
      description: "Fast-Food",
      bgColor: Colors.amber,
    ),
    CategoryModel(
      catId: 3,
      imagePath: "assets/images/fuel.png",
      description: "Fuel",
      bgColor: Colors.blue,
    ),
    CategoryModel(
      catId: 4,
      imagePath: "assets/images/market.png",
      description: "Grocery",
      bgColor: Colors.red,
    ),
    CategoryModel(
      catId: 5,
      imagePath: "assets/images/mutual_fund.png",
      description: "Mutual-Fund",
      bgColor: Colors.green,
    ),
    CategoryModel(
      catId: 6,
      imagePath: "assets/images/restaurant.png",
      description: "Restaurant",
      bgColor: Colors.pink,
    ),
    CategoryModel(
      catId: 7,
      imagePath: "assets/images/shopping.png",
      description: "Shopping",
      bgColor: Colors.indigo,
    ),
    CategoryModel(
      catId: 8,
      imagePath: "assets/images/taxes.png",
      description: "Income-Tax",
      bgColor: Colors.deepPurpleAccent,
    ),
    CategoryModel(
      catId: 9,
      imagePath: "assets/images/travel.png",
      description: "Travel",
      bgColor: Colors.white,
    ),
  ];
}
