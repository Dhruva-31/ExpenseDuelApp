import 'package:expense_duel_app/bloc/duel_add_screen_bloc/bloc/duel_add_bloc.dart';
import 'package:expense_duel_app/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNewDuelScreen extends StatelessWidget {
  AddNewDuelScreen({super.key});
  final DuelAddBloc duelAddBloc = DuelAddBloc();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.maxFinite,
        height: double.maxFinite,
        child: BlocConsumer<DuelAddBloc, DuelAddState>(
          listener: (context, state) {
            if (state is DuelAddedSuccesState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Duel added successfully!')),
              );
            } else if (state is DuelAddErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            } else if (state is DuelAddShowDuelScreenState) {
              Navigator.of(context).pop();
            }
          },
          builder: (context, state) {
            if (state is DuelAddLoadingState) {
              return Center(child: CircularProgressIndicator());
            } else {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.maxFinite,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            context.read<DuelAddBloc>().add(
                              DuelAddBackButtonClickedEvent(),
                            );
                          },
                          icon: Icon(Icons.arrow_back),
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Create new duel',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 120,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        Card(
                          elevation: 10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: SizedBox(
                            width: double.maxFinite,
                            height: 550,
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    SizedBox(height: 10),
                                    Stack(
                                      children: [
                                        SizedBox(
                                          height: 75,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CircleAvatar(
                                                radius: 30,
                                                child: Icon(Icons.people),
                                              ),
                                              CircleAvatar(
                                                radius: 30,
                                                child: Icon(Icons.people),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Positioned(
                                          top: 55,
                                          left: 150,
                                          child: Icon(Icons.handshake),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 80),
                                    TextfieldWidget(
                                      title: 'Duel Title',
                                      desc: 'eg.,November Budget',
                                      icon: Icon(Icons.title),
                                      controller: nameController,
                                    ),
                                    SizedBox(height: 30),
                                    TextfieldWidget(
                                      title: 'Total Budget (per person)',
                                      desc: '1000',
                                      icon: Icon(Icons.currency_rupee),
                                      controller: budgetController,
                                    ),
                                    SizedBox(height: 30),
                                    TextfieldWidget(
                                      title: 'Duration (days)',
                                      desc: '30',
                                      icon: Icon(Icons.calendar_month),
                                      controller: durationController,
                                    ),
                                    SizedBox(height: 30),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextfieldWidget(
                                            title: 'Invite participants',
                                            desc: 'Enter username or email',
                                            icon: Icon(Icons.person_add_alt),
                                            controller: emailController,
                                          ),
                                        ),
                                        SizedBox(width: 20),
                                        TextButton(
                                          onPressed: () {},
                                          style: TextButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            minimumSize: Size(50, 50),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                          child: Text(
                                            'Add',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 40),
                        TextButton(
                          onPressed: () {
                            context.read<DuelAddBloc>().add(
                              DuelAddScreenStartDuelButtonCLickedEvent(
                                nameController: nameController,
                                budgetController: budgetController,
                                durationController: durationController,
                                emailController: emailController,
                              ),
                            );
                            Navigator.of(context).pop();
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.blue,
                            minimumSize: Size(double.infinity, 70),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Start Duel',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
