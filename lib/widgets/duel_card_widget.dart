import 'package:expense_duel_app/bloc/duel_screen_bloc/duel_bloc.dart';
import 'package:expense_duel_app/models/duel_model.dart';
import 'package:expense_duel_app/widgets/animation_progress_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DuelCardWidget extends StatefulWidget {
  final DuelModel duelModel;
  const DuelCardWidget({super.key, required this.duelModel});

  @override
  State<DuelCardWidget> createState() => _DuelCardWidgetState();
}

class _DuelCardWidgetState extends State<DuelCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(30),
      ),
      child: SizedBox(
        width: double.maxFinite,
        height: 380,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.duelModel.title,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  IconButton(
                    onPressed: () {
                      print('button clciked');
                      context.read<DuelBloc>().add(
                        DuelScreenDetailsButtonClickedEvent(),
                      );
                    },
                    icon: Icon(Icons.navigate_next),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 120,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 176, 242, 178),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Center(
                      child: Text(
                        '${widget.duelModel.remainingDays} days left',
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall!.copyWith(color: Colors.green),
                      ),
                    ),
                  ),
                  Container(
                    width: 130,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 221, 224, 221),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Center(
                      child: Text(
                        '\$${widget.duelModel.totalBudget}',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: const Color.fromARGB(255, 85, 86, 85),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        child: Text(
                          widget.duelModel.participant1.substring(0, 1),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(widget.duelModel.participant1),
                    ],
                  ),
                  Text('\$250', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
              AnimatedProgressBar(progress: 0.5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        child: Text(
                          '${widget.duelModel.participant2?.substring(0, 1)}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text('${widget.duelModel.participant2}'),
                    ],
                  ),

                  Text('\$250'),
                ],
              ),
              AnimatedProgressBar(progress: 0.7),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'You\'re spending',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '\$230 more',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Colors.green),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
