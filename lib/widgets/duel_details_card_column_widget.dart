import 'package:expense_duel_app/widgets/animation_circular_progress_bar_widget.dart';
import 'package:flutter/material.dart';

class DuelDetailsCardColumnWidget extends StatelessWidget {
  const DuelDetailsCardColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          AnimatedCircularProgress(percentage: 0.5),
          CircleAvatar(
            radius: 25,
            child: Text(
              'You',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Colors.black,
                fontSize: 18,
              ),
            ),
          ),
          Column(
            children: [
              Text('You', style: Theme.of(context).textTheme.bodyMedium),
              Text(
                '\$250',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: const Color.fromARGB(255, 113, 111, 111),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
