import 'package:expense_duel_app/bloc/duel_screen_bloc/duel_bloc.dart';
import 'package:expense_duel_app/screens/add_new_duel_screen.dart';
import 'package:expense_duel_app/screens/duel_details_screen.dart';
import 'package:expense_duel_app/widgets/duel_card_Widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Duelscreen extends StatefulWidget {
  const Duelscreen({super.key});

  @override
  State<Duelscreen> createState() => _DuelscreenState();
}

class _DuelscreenState extends State<Duelscreen> {
  @override
  void initState() {
    context.read<DuelBloc>().add(DuelScreenInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.maxFinite,
        height: double.maxFinite,
        child: Stack(
          children: [
            BlocListener<DuelBloc, DuelState>(
              listener: (context, state) {
                if (state is DuelAddScreenShowState) {
                  Navigator.of(context)
                      .push(
                        MaterialPageRoute(
                          builder: (context) => AddNewDuelScreen(),
                        ),
                      )
                      .then((value) {
                        context.read<DuelBloc>().add(DuelScreenInitialEvent());
                      });
                }
              },
              child: Container(
                width: double.maxFinite,
                height: 180,
                decoration: BoxDecoration(
                  color: Theme.of(context).canvasColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 30,
                    left: 30,
                    right: 30,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        child: Text(
                          'DH',
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(color: Colors.black),
                        ),
                      ),
                      Text(
                        'Your Duels',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(255, 255, 255, 0.3),
                          borderRadius: BorderRadius.circular(30),
                          border: BoxBorder.all(color: Colors.white, width: 1),
                        ),
                        child: IconButton(
                          color: Colors.black,
                          padding: EdgeInsets.all(2),
                          onPressed: () {
                            context.read<DuelBloc>().add(
                              DuelScreenAddButtonClickedEvent(),
                            );
                          },
                          icon: Icon(Icons.add),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 110,
              left: 0,
              right: 0,
              bottom: 0,
              child: BlocConsumer<DuelBloc, DuelState>(
                listener: (context, state) {
                  if (state is DuelDetailsLoadedState) {
                    Navigator.of(context)
                        .push(
                          MaterialPageRoute(
                            builder: (context) => Dueldetailsscreen(),
                          ),
                        )
                        .then((value) {
                          context.read<DuelBloc>().add(
                            DuelScreenInitialEvent(),
                          );
                        });
                  }
                },
                builder: (context, state) {
                  if (state is DuelLoadingState) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is DuelDataLoadedState) {
                    return StreamBuilder(
                      stream: state.duelStream,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              'Error: ${snapshot.error}',
                              style: const TextStyle(color: Colors.red),
                            ),
                          );
                        }
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return CircularProgressIndicator();
                        }
                        final duels = snapshot.data ?? [];
                        // if (duels.isEmpty) {
                        //   return const Center(
                        //     child: Text(
                        //       'No duels yet!',
                        //       style: TextStyle(
                        //         fontSize: 16,
                        //         color: Colors.grey,
                        //       ),
                        //     ),
                        //   );
                        // }
                        return ListView.builder(
                          itemCount: duels.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20.0,
                                vertical: 010,
                              ),
                              child: DuelCardWidget(duelModel: duels[index]),
                            );
                          },
                        );
                      },
                    );
                  } else if (state is DuelErrorState) {
                    return Center(child: Text(state.error));
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
