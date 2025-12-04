import 'package:flutter/material.dart';

class History extends StatelessWidget {
  final int index;
  final String question;
  final String playerAnswer;
  final List<String> choices;
  final String correctAnswer;

  const History({
    super.key,
    required this.index,
    required this.question,
    required this.playerAnswer,
    required this.choices,
    required this.correctAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Q${index + 1}. $question",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Column(
              children: choices.map((choice) {
                bool isCorrect = (choice == correctAnswer);
                bool isPlayer = (choice == playerAnswer);

                IconData icon;
                Color color;

                if (isCorrect) {
                  icon = Icons.check_circle;
                  color = Colors.green;
                } else if (isPlayer && !isCorrect) {
                  icon = Icons.cancel;
                  color = Colors.red;
                } else {
                  icon = Icons.circle_outlined;
                  color = Colors.black;
                }

                return Row(
                  children: [
                    Icon(
                      icon,
                      color: color,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      choice,
                      style: TextStyle(
                        fontSize: 16,
                        color: color,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
