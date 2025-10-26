import 'package:flutter/material.dart';

class AnimatedCircularProgress extends StatelessWidget {
  final double percentage;

  const AnimatedCircularProgress({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: percentage),
      duration: Duration(seconds: 1),
      builder: (context, value, child) {
        return SizedBox(
          width: 100,
          height: 100,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: value,
                backgroundColor: Colors.grey[300],
                color: const Color.fromARGB(255, 54, 120, 200),
                strokeWidth: 10,
                strokeCap: StrokeCap.round,
              ),
              Center(
                child: Text(
                  "${(value * 100).toInt()}%",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
