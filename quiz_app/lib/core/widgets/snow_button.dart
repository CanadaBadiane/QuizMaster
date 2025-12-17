import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/snow_provider.dart';

class SnowButton extends StatelessWidget {
  const SnowButton({super.key});

  @override
  Widget build(BuildContext context) {
    final snowProvider = Provider.of<SnowProvider>(context);

    return IconButton(
      icon: Icon(
        snowProvider.showSnow
            ? Icons.notifications_active
            : Icons.notifications,
        color: snowProvider.showSnow
            ? Colors.lightBlue
            : const Color.fromARGB(255, 238, 207, 5),
      ),
      tooltip: snowProvider.showSnow
          ? 'Désactiver la neige'
          : 'Activer la neige',
      onPressed: () {
        snowProvider.toggleSnow();
      },
    );
  }
}
