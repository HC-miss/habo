import 'package:flutter/material.dart';

class OneDay extends StatelessWidget {
  final DateTime date;
  final Color color;
  final Widget? child;

  const OneDay({
    super.key,
    required this.date,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        // 1:1 正方形
        aspectRatio: 1,
        child: Container(
          margin: const EdgeInsets.all(4.0),
          child: Material(
            color: color,
            borderRadius: BorderRadius.circular(10.0),
            elevation: 2,
            shadowColor: Theme.of(context).shadowColor,
            child: Container(
              alignment: Alignment.center,
              child:
                  child ??
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: date.weekday > 5 ? Colors.red.shade300 : null,
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
