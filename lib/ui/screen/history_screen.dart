import 'package:flutter/material.dart';
import '../../models/quiz.dart';
import '../widgets/history.dart';

class HistoryScreen extends StatelessWidget {
  final Quiz q;
  final VoidCallback goToWelcome;

  const HistoryScreen({
    super.key,
    required this.q,
    required this.goToWelcome,
  });

  @override
  Widget build(BuildContext context) {
    final answers = q.player.answers;

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: goToWelcome,
        ),
      ),

      body: ListView.builder(
        itemCount: answers.length,
        itemBuilder: (context, i) {
          final ans = answers[i];
          final question = q.getQuestionById(ans.question);

          return History(
            index: i,
            question: question.title,
            choices: question.choices,
            playerAnswer: ans.answerChoice,
            correctAnswer: question.goodChoice,
          );
        },
      ),
    );
  }
}
