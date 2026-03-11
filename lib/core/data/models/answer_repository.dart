

import 'dart:convert';

class Answer {
  int id;
  int userId;
  String puzzleId;
  String solutionId;
  String? answer;
  bool isCorrect;

  Answer({
    required this.id,
    required this.userId,
    required this.puzzleId,
    required this.solutionId,
    this.answer,
    required this.isCorrect,
  });

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      id: json['id'],
      userId: json['user_id'],
      puzzleId: json['puzzle_id'].toString(),
      solutionId: json['solution_id'].toString(),
      answer: json['answer'],
      isCorrect: json['iscorrect'].toString().toLowerCase() == 'true',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'puzzle_id': puzzleId,
      'solution_id': solutionId,
      'answer': answer,
      'iscorrect': isCorrect.toString(),
    };
  }
}


List<Answer> parsePuzzleAnswers(String jsonStr) {
  final parsed = jsonDecode(jsonStr) as List;
  return parsed.map((json) => Answer.fromJson(json)).toList();
}
