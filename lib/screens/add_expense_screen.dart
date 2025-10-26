import 'package:expense_duel_app/bloc/expense_add_screen_bloc/bloc/expense_add_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        BlocListener<ExpenseAddBloc, ExpenseAddState>(
          listener: (context, state) {
            if (state is ExpenseAddShowDuelDetailsScreenState) {
              Navigator.of(context).pop();
            }
          },
          child: Container(
            width: double.maxFinite,
            height: 140,
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20, left: 10, right: 30),
              child: Row(
                children: [
                  IconButton(
                    color: Colors.black,
                    padding: EdgeInsets.all(2),
                    onPressed: () {
                      context.read<ExpenseAddBloc>().add(
                        ExpenseAddBackButtonClickedEvent(),
                      );
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  SizedBox(width: 20),
                  Text(
                    'Add Expense',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 110,
          left: 10,
          right: 10,
          child: SizedBox(
            width: double.infinity,
            height: 500,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color.fromARGB(255, 228, 225, 225),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        prefixIcon: Icon(Icons.currency_rupee_sharp),
                        hintText: '0.00',
                        contentPadding: EdgeInsets.symmetric(vertical: 22),
                      ),
                      keyboardType: TextInputType.numberWithOptions(),
                    ),
                    Text(
                      'Category',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 1,
                            ),
                        itemCount: 6,
                        itemBuilder: (context, index) {
                          return Card(
                            color: Colors.blue,
                            child: Center(child: Text('Item ${index + 1}')),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
