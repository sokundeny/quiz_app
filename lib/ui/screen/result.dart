import 'package:flutter/material.dart';

class Result extends StatelessWidget {

  final int score;
  final VoidCallback goToWelcome;
  final VoidCallback goToHistory;

  const Result({
    super.key,
    required this.score,
    required this.goToWelcome,
    required this.goToHistory
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color:Colors.blue,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 24,
          children: [
            Text("This is the score you get $score",
             style: TextStyle(
              color: Colors.white,
              fontSize: 38
             ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 24,
              children: [
                ElevatedButton(
                  onPressed: goToWelcome, 
                  child: Text("Take the quiz Again")
                ),
                ElevatedButton(
                  onPressed: goToHistory, 
                  child: Text("View History")
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}