import 'package:flutter/material.dart';
import '../services/game_service.dart';
import '../widgets/stat_card.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final game = GameService();

  @override
  void initState() {
    super.initState();
    game.nextQuestion(() => setState(() {}));
  }

  @override
  void dispose() {
    game.timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Word Sprint')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                StatCard(title: 'Очки', value: game.score.toString()),
                StatCard(title: 'Рекорд', value: game.bestScore.toString()),
                StatCard(title: 'Жизни', value: game.lives.toString()),
              ],
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(value: game.timeLeft / 10),
            const SizedBox(height: 30),
            Text(game.currentWord.english, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ...game.options.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => setState(() => game.checkAnswer(e, () => setState(() {}))),
                  child: Text(e),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}