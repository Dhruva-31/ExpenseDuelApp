import 'package:expense_duel_app/bloc/duel_details_screen_bloc/bloc/duel_details_bloc.dart';
import 'package:expense_duel_app/screens/add_expense_screen.dart';
import 'package:expense_duel_app/widgets/duel_details_card_column_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Dueldetailsscreen extends StatelessWidget {
  const Dueldetailsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              BlocListener<DuelDetailsBloc, DuelDetailsState>(
                listener: (context, state) {
                  if (state is DuelDetailsShowDuelScreenState) {
                    Navigator.of(context).pop();
                  } else if (state is DuelDetailsShowExpenseAddScreenState) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => AddExpenseScreen(),
                      ),
                    );
                  }
                },
                child: Container(
                  width: double.maxFinite,
                  height: 220,
                  decoration: BoxDecoration(
                    color: Theme.of(context).canvasColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 60,
                      left: 10,
                      right: 30,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          color: Colors.black,
                          padding: EdgeInsets.all(2),
                          onPressed: () {
                            context.read<DuelDetailsBloc>().add(
                              DuelDetailsScreenBackNavigationEvent(),
                            );
                          },
                          icon: Icon(Icons.arrow_back),
                        ),
                        SizedBox(width: 20),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'October Budget Battle',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 60.0),
                              child: Text(
                                '12 days remaining',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      color: const Color.fromARGB(
                                        255,
                                        64,
                                        63,
                                        63,
                                      ),
                                    ),
                              ),
                            ),
                          ],
                        ),

                        // Container(
                        //   width: 40,
                        //   height: 40,
                        //   decoration: BoxDecoration(
                        //     color: const Color.fromRGBO(255, 255, 255, 0.3),
                        //     borderRadius: BorderRadius.circular(30),
                        //     border: BoxBorder.all(
                        //       color: Colors.white,
                        //       width: 1,
                        //     ),
                        //   ),
                        //   child: IconButton(
                        //     color: Colors.black,
                        //     padding: EdgeInsets.all(2),
                        //     onPressed: () {},
                        //     icon: Icon(Icons.add),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 150,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(30),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 300,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          DuelDetailsCardColumnWidget(),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 83,
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'You\'re Winning!',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(
                                          fontSize: 14,
                                          color: Colors.white,
                                        ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                '\$230 less',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          DuelDetailsCardColumnWidget(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 300),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Expenses',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text('View All'),
                    ],
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 6,
                          child: SizedBox(
                            width: double.infinity,
                            height: 100,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(Icons.shopping_bag),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text('Food'),
                                        SizedBox(width: 10),
                                        Container(
                                          width: 50,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            color: const Color.fromARGB(
                                              255,
                                              235,
                                              197,
                                              242,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'You',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge!
                                                  .copyWith(
                                                    color: const Color.fromARGB(
                                                      255,
                                                      80,
                                                      4,
                                                      94,
                                                    ),
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text('Grocery Shopping'),
                                  ],
                                ),
                                Text('\$45'),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        onPressed: () {
          context.read<DuelDetailsBloc>().add(
            DuelDetailsScreenFloatingActionButtonClickedEvent(),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
