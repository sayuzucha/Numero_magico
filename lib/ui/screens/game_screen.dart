import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../widgets/attempt_input.dart';
import '../widgets/attempts_list.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GameProvider>().status;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Número Mágico'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<GameProvider>().resetGame(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (status == GameStatus.idle) const AttemptInput(),
            if (status == GameStatus.playing) _PlayingSection(),
            if (status == GameStatus.won || status == GameStatus.lost)
              _ResultBanner(),
            const SizedBox(height: 16),
            const Expanded(child: AttemptsList()),
          ],
        ),
      ),
    );
  }
}

class _PlayingSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final attemptsLeft = context.watch<GameProvider>().attemptsLeft;

    return Column(
      children: [
        Text(
          'Intentos restantes: $attemptsLeft',
          style: Theme.of(context).textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => context.read<GameProvider>().computerGuess(),
          icon: const Icon(Icons.psychology),
          label: const Text('Que la compu adivine'),
        ),
      ],
    );
  }
}

class _ResultBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final status = context.watch<GameProvider>().status;
    final isWon = status == GameStatus.won;

    return Card(
      color: isWon
          ? Theme.of(context).colorScheme.primaryContainer
          : Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          isWon ? ' ¡La computadora adivinó tu número!' : '😢 La computadora no pudo adivinar.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}