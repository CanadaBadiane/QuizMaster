import 'package:flutter/material.dart';

class TimerBadge extends StatelessWidget {
  final int seconds;

  const TimerBadge({super.key, required this.seconds});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: seconds <= 5 ? Colors.redAccent : Colors.blueGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Temps restant : ${seconds}s',
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
