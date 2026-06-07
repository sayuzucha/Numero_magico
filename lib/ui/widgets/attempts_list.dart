import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';

class AttemptsList extends StatelessWidget {
  const AttemptsList({super.key});

  @override
  Widget build(BuildContext context) {
    final attempts = context.watch<GameProvider>().attempts;

    if (attempts.isEmpty) {
      return const Center(child: Text('Aún no hay intentos.'));
    }

    return ListView.builder(
      itemCount: attempts.length,
      itemBuilder: (_, i) {
        final item = attempts[i];
        return ListTile(
          leading: CircleAvatar(child: Text('${i + 1}')),
          title: Text('Intento: ${item.guess}'),
          trailing: Text(item.hint),
        );
      },
    );
  }
}