import 'package:flutter/foundation.dart';

enum GameStatus { idle, playing, won, lost }

class AttemptResult {
  final int guess;
  final String hint;

  AttemptResult({required this.guess, required this.hint});
}

class GameProvider with ChangeNotifier {
  static const int _maxAttempts = 7;

  int? _secretNumber;
  int _low = 1;
  int _high = 800;
  final List<AttemptResult> _attempts = [];
  GameStatus _status = GameStatus.idle;

  int? get secretNumber => _secretNumber;
  int get attemptsLeft => _maxAttempts - _attempts.length;
  List<AttemptResult> get attempts => List.unmodifiable(_attempts);
  GameStatus get status => _status;

  void setSecretNumber(int number) {
    _secretNumber = number;
    _low = 1;
    _high = 800;
    _attempts.clear();
    _status = GameStatus.playing;
    notifyListeners();
  }

  void computerGuess() {
    if (_status != GameStatus.playing || _secretNumber == null) return;

    final guess = (_low + _high) ~/ 2;
    final diff = (guess - _secretNumber!).abs();

    String hint;

    if (diff == 0) {
      hint = '🎉 ¡Lo adiviné!';
      _attempts.add(AttemptResult(guess: guess, hint: hint));
      _status = GameStatus.won;
      notifyListeners();
      return;
    }

    if (guess < _secretNumber!) {
      _low = guess + 1;
    } else {
      _high = guess - 1;
    }

    if (diff <= 10) {
      hint = ' Muy cerca';
    } else if (diff <= 50) {
      hint = ' Cerca';
    } else if (diff <= 100) {
      hint = '️ Tibio';
    } else if (diff <= 200) {
      hint = '️ Lejos';
    } else {
      hint = '   Muy lejos';
    }

    _attempts.add(AttemptResult(guess: guess, hint: hint));

    if (_attempts.length >= _maxAttempts) {
      _status = GameStatus.lost;
    }

    notifyListeners();
  }

  void resetGame() {
    _secretNumber = null;
    _low = 1;
    _high = 800;
    _attempts.clear();
    _status = GameStatus.idle;
    notifyListeners();
  }
}