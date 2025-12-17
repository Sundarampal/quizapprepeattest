class QuestionSet {
  final List<Question> questions;

  QuestionSet({required this.questions});

  factory QuestionSet.fromJson(Map<String, dynamic> json) {
    return QuestionSet(
      questions: (json['questions'] as List)
          .map((e) => Question.fromJson(e))
          .toList(),
    );
  }
}

class Question {
  final String question;
  final Map<String, String> options;
  final String answer;

  Question({
    required this.question,
    required this.options,
    required this.answer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      question: json['question'],
      options: Map<String, String>.from(json['options']),
      answer: json['answer'],
    );
  }
}
