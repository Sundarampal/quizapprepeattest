class QuestionSet {
  final String chapter;
  final int classNo;
  final String subject;
  final List<Question> questions;

  QuestionSet({
    required this.chapter,
    required this.classNo,
    required this.subject,
    required this.questions,
  });

  factory QuestionSet.fromJson(Map<String, dynamic> json) {
    return QuestionSet(
      chapter: json['chapter'],
      classNo: json['class'],
      subject: json['subject'],
      questions: (json['questions'] as List)
          .map((e) => Question.fromJson(e))
          .toList(),
    );
  }
}

class Question {
  final int id;
  final String question;
  final Map<String, String> options;
  final String answer;

  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.answer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      question: json['question'],
      options: Map<String, String>.from(json['options']),
      answer: json['answer'],
    );
  }
}
