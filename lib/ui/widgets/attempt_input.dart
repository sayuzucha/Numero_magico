import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';

class AttemptInput extends StatefulWidget {
  const AttemptInput({super.key});

  @override
  State<AttemptInput> createState() => _AttemptInputState();
}

class _AttemptInputState extends State<AttemptInput> {
  final _controller = TextEditingController();

  void _submit() {
    final value = int.tryParse(_controller.text);
    if (value == null) return;
    context.read<GameProvider>().setSecretNumber(value);
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Piensa un número y escríbelo.\nLa computadora intentará adivinarlo.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            labelText: 'Tu número secreto',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: _submit, child: const Text('Confirmar número')),
      ],
    );
  }
}