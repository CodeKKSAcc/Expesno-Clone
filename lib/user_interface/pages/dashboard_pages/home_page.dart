import 'package:expenso_clone/data/database/database_exp.dart';
import 'package:expenso_clone/data/models/expense_model.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_bloc.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_event.dart';
import 'package:expenso_clone/user_interface/pages/add_expense/expense_bloc/expense_state.dart';
import 'package:expenso_clone/utility/app_constants/expense_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class HomePage extends StatelessWidget {
  List<ExpenseModel> allData = [];

  bool isLoading = false;

  DateFormat myDf = DateFormat.yMMMEd();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Monety"), actions: [Icon(Icons.search)]),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoadingState) {
            isLoading = true;
            return CircularProgressIndicator(color: Colors.blue);
          }
          if (state is ExpenseErrorState) {
            isLoading = false;
            return Center(
              child: Text(state.errorMsg, style: TextStyle(fontSize: 36)),
            );
          }
          if (state is ExpenseLoadedState) {
            isLoading = false;

            allData = state.allModel;

            return ListView.builder(
              itemCount: allData.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                int eCatId = allData[index].eCategoryId;

                return Container(
                  height: 150,
                  width: double.infinity,
                  padding: EdgeInsets.all(9),
                  margin: EdgeInsets.only(right: 15,left: 15, top: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(width: 2.7),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text((myDf.format(DateTime(allData[index].eCreatedAt)))),
                          Spacer(),
                          Text(allData[index].amount.toString()),
                        ],
                      ),
                      Divider(),
                      Row(
                        children: [
                          Image.asset(
                            ExpenseCategory.expCategory[eCatId].imagePath,
                            height: 75,
                            width: 75,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(width: 18),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(allData[index].eTitle),
                              SizedBox(height: 9),
                              Text(allData[index].eRemark),
                            ],
                          ),
                          Spacer(),
                          Text(allData[index].amount.toString()),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}
