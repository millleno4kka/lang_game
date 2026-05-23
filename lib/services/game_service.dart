import 'dart:async';
import 'dart:math';
import '../data/words_data.dart';
import '../models/word_model.dart';

class GameService {
  final Random random = Random();
  late WordModel currentWord;
  List<String> options = [];
  int score = 0;
  int bestScore = 0;
  int lives = 3;
  int timeLeft = 10;
  Timer? timer;

  void nextQuestion(Function updateUI) {
    currentWord = words[random.nextInt(words.length)];
    final all = words.map((e) => e.russian).toList()..shuffle();
    options = {currentWord.russian, ...all.take(2)}.toList()..shuffle();

    timer?.cancel();
    timeLeft = 10;
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      timeLeft--;
      if (timeLeft <= 0) {
        checkAnswer('', updateUI);
      }
      updateUI();
    });
    updateUI();
  }

  void checkAnswer(String answer, Function updateUI) {
    timer?.cancel();
    if (answer == currentWord.russian) {
      score += timeLeft * 10;
      if (score > bestScore) bestScore = score;
    } else {
      lives--;
      if (lives <= 0) {
        score = 0;
        lives = 3;
      }
    }
    nextQuestion(updateUI);
  }
}