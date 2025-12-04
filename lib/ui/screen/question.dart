import 'package:flutter/material.dart';
import '../../models/quiz.dart';
import '../widgets/answer.dart';

class QuestionScreen extends StatelessWidget {
  final Quiz quiz;
  final int index;
  final Function(String) onAnswer;

  const QuestionScreen({
    super.key,
    required this.quiz,
    required this.index,
    required this.onAnswer,
  });

  @override
  Widget build(BuildContext context) {
    final question = quiz.questions[index];

    return Scaffold(
      appBar: AppBar(
        title: Text("Question ${index + 1}/${quiz.questions.length}"),
      ),
      body: Container(
        color: Colors.blue,
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              question.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ...question.choices.map(
              (choice) => AnswerTile(
                text: choice,
                onTap: () {
                  onAnswer(choice);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
