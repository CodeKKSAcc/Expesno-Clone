import 'package:expenso_clone/data/models/expense_model.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_bloc.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_event.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_state.dart';
import 'package:expenso_clone/utility/app_constants/app_routes.dart';
import 'package:expenso_clone/utility/app_constants/expense_category.dart';
import 'package:expenso_clone/utility/ui_helper/decoration_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  List<String> allExpType = ["Debit", "Credit"];

  int selectedExp = 0;
  DateTime? createdTime;

  DateFormat df = DateFormat.yMd();

  bool isLoading = false;

  int selectedCategoryId = 0;
  int selectedExpType = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add expense"),
        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            SizedBox(height: 90),
            TextField(
              controller: titleController,
              decoration: myFieldDecor(
                hintText: "Enter expense title",
                labelText: "Title",
              ),
            ),
            SizedBox(height: 18),
            TextField(
              controller: remarkController,
              decoration: myFieldDecor(
                hintText: "Enter expense remark",
                labelText: "Remark",
              ),
            ),
            SizedBox(height: 18),
            TextField(
              controller: amountController,
              decoration: myFieldDecor(
                hintText: "Enter expense amount",
                labelText: "Amount",
              ),
            ),
            SizedBox(height: 18),
            StatefulBuilder(
              builder: (context, sS) {
                return DropdownButtonFormField(
                  initialValue: selectedExp,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                  ),
                  onChanged: (currentIndex) {
                    selectedExp = currentIndex ?? 0;
                    sS(() {});
                  },
                  items: List.generate(allExpType.length, (index) {
                    return DropdownMenuItem(
                      value: index,
                      child: Text(allExpType[index]),
                    );
                  }),
                );
              },
            ),
            SizedBox(height: 18),
            StatefulBuilder(
              builder: (context, sS) {
                return InkWell(
                  onTap: () async {
                    createdTime = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now().subtract(Duration(days: 365)),
                      lastDate: DateTime.now(),
                    );
                    sS(() {});
                  },
                  child: Container(
                    alignment: Alignment(0, 0),
                    height: 60,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      border: Border.all(),
                    ),
                    child: Text(
                      "Created time ->  ${df.format(createdTime ?? DateTime.now())}",
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 18),
            StatefulBuilder(
              builder: (context, sS) {
                return InkWell(
                  onTap: () async {
                    showBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(60),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Chose a category",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 27),
                              Expanded(
                                child: GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 3,
                                      ),
                                  itemCount: ExpenseCategory.expCategory.length,
                                  itemBuilder: (context, indx) {
                                    return InkWell(
                                      onTap: () {
                                        selectedCategoryId = indx;
                                        sS(() {});
                                        Navigator.pop(context);
                                      },
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            alignment: Alignment(0, 0),
                                            height: 75,
                                            width: 75,
                                            padding: EdgeInsets.all(9),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: ExpenseCategory
                                                  .expCategory[indx]
                                                  .bgColor,
                                            ),
                                            child: Image.asset(
                                              ExpenseCategory
                                                  .expCategory[indx]
                                                  .imagePath,
                                              fit: BoxFit.fill,
                                              height: 45,
                                              width: 45,
                                            ),
                                          ),
                                          SizedBox(height: 6),
                                          Text(
                                            ExpenseCategory
                                                .expCategory[indx]
                                                .description,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
                    alignment: Alignment(0, 0),
                    height: 60,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      border: Border.all(),
                    ),
                    child: selectedCategoryId > 0
                        ? Container(
                            height: 63,
                            padding: EdgeInsets.all(9),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  ExpenseCategory
                                      .expCategory[selectedCategoryId]
                                      .imagePath,
                                  fit: BoxFit.fill,
                                ),
                                SizedBox(width: 18),
                                Text(
                                  ExpenseCategory
                                      .expCategory[selectedCategoryId]
                                      .description,
                                ),
                              ],
                            ),
                          )
                        : Text("Category"),
                  ),
                );
              },
            ),
            SizedBox(height: 18),
            BlocConsumer<ExpenseBloc, ExpenseState>(
              listener: (context, state) {
                if (state is ExpenseLoadingState) {
                  isLoading = true;
                }
                if (state is ExpenseLoadedState) {
                  isLoading = false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Expense added successfully !!!"),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
                if (state is ExpenseErrorState) {
                  isLoading = false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Something went wrong"),
                      backgroundColor: Colors.red,
                    ),
                  );
                  Navigator.pushReplacementNamed(context, AppRoutes.home_page);
                }
              },
              builder: (context, state) {
                return SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      context.read<ExpenseBloc>().add(
                        AddExpenseEvent(
                          newExp: ExpenseModel(
                            uId: 0,
                            eTitle: titleController.text,
                            eRemark: remarkController.text,
                            eCategoryId: selectedCategoryId,
                            eType: selectedExp,
                            // 0-> Debit, 1-> Credit
                            amount: double.parse(amountController.text),
                            eCreatedAt: (createdTime ?? DateTime.now())
                                .millisecondsSinceEpoch,
                          ),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.lightBlueAccent,
                    ),
                    child: isLoading
                        ? Row(
                            children: [
                              CircularProgressIndicator(color: Colors.white),
                              SizedBox(width: 15),
                              Text(
                                "Loading",
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          )
                        : Text(
                            "Save Expense",
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
