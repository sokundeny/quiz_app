import 'package:uuid/uuid.dart';

class Question{
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int point;

  Question({String? id,required this.title, required this.choices, required this.goodChoice,this.point=1}) : id = id ?? const Uuid().v4();

}

class Answer{
  final String id;
  final String question;
  final String answerChoice;
  

  Answer({ String? id,required this.question, required this.answerChoice}): id = id ?? const Uuid().v4();

}

class Player {
  final String id;
  List<Answer> answers = [];

  Player({String? id}) : id = id ?? const Uuid().v4();

  void addAnswer(Answer answer) {
    answers.add(answer);
  }

  int getScoreInPoint(List<Question> questions) {
    int total = 0;
    for (var ans in answers) {
      final q = questions.firstWhere((q) => q.id == ans.question);
      if (ans.answerChoice == q.goodChoice) {
        total += q.point;
      }
    }
    return total;
  }
}

class Quiz {
  String id;
  List<Question> questions;
  Player player=Player();

  Quiz({String? id,required this.questions}): id = id ?? const Uuid().v4();
  
  Question getQuestionById(String id) => questions.firstWhere((q) => q.id == id); 

  Answer? getAnswerById(String id) { 
      for (var a in player.answers) { if (a.id == id) return a; } 
    return null; 
  }
}