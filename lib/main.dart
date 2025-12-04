import 'package:flutter/material.dart';
import './ui/screen/welcome.dart';
import './models/quiz.dart';
import './ui/screen/question.dart';
import './ui/screen/result.dart';
import './ui/screen/history_screen.dart';

enum Screen { welcome, question, result, history }

List<Question> q=[
    Question(
      title: "What is the capital of France?",
      choices: ["Paris", "London", "Rome", "Berlin"],
      goodChoice: "Paris",
    ),
    Question(
      title: "Which planet is known as the Red Planet?",
      choices: ["Earth", "Mars", "Jupiter", "Venus"],
      goodChoice: "Mars",
    ),
    Question(
      title: "Which language is used to develop Flutter apps?",
      choices: ["Java", "Dart", "Kotlin", "Swift"],
      goodChoice: "Dart",
    ),
    Question(
      title: "2 + 2 = ?",
      choices: ["3", "4", "5", "6"],
      goodChoice: "4",
    ),
  ];

Quiz quiz = Quiz(questions: q);

void main(){
  runApp(MaterialApp(
    home: QuizApp(),
  ));
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {

  Screen currentScreen=Screen.welcome;
  int currentIndex = 0;

  void startQuiz() {
    setState(() {
      currentScreen = Screen.question;
      currentIndex = 0;
      quiz.player=Player();
    });
  }

  void answerQuestion(String selectedChoice) {
    final q = quiz.questions[currentIndex];

    quiz.player.addAnswer(
      Answer(
        question: q.id,
        answerChoice: selectedChoice,
      ),
    );

    setState(() {
      currentIndex++;
      if (currentIndex >= quiz.questions.length) {
        currentScreen = Screen.result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    switch(currentScreen){
      case Screen.welcome:
        return WelcomeScreen(click: startQuiz);
        
      case Screen.question:
        return QuestionScreen(
          quiz: quiz,
          index: currentIndex,
          onAnswer: answerQuestion,
        );

      case Screen.result:
        return Result(
          score: quiz.player.getScoreInPoint(q), 
          goToWelcome: (){
            setState(() {
              currentScreen=Screen.welcome;
            });
          },
          goToHistory: (){
            setState(() {
              currentScreen=Screen.history;
            });
          },
        );
      case Screen.history:
        return HistoryScreen(
          q: quiz, 
          goToWelcome: (){
            setState(() {
              currentScreen=Screen.welcome;
            });
          }
        );
    }
  }
}