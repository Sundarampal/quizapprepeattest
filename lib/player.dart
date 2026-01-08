import 'package:flutter/material.dart';
import 'questionset.dart';
import 'utilities.dart';
import 'results.dart';

class Player extends StatefulWidget {
  final String quizTitle;
  final String questionsUrl;

  const Player({
    super.key,
    required this.quizTitle,
    required this.questionsUrl,
    required String quizId,
  });

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  QuestionSet? questionSet;
  int qIndex = 0;
  int score = 0;

  List<String?> userAnswers = [];

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    final data = await Utilities.downloadJson(widget.questionsUrl);
    if (data == null) return;

    setState(() {
      questionSet = QuestionSet.fromJson(data);
      userAnswers =
      List<String?>.filled(questionSet!.questions.length, null);
    });
  }
  
  void _selectOption(String key) {
    if (userAnswers[qIndex] != null) return; // already answered

    final q = questionSet!.questions[qIndex];

    if (key == q.answer) {
      score++;
    }

    setState(() {
      userAnswers[qIndex] = key; // lock answer
    });
  }

  void _nextQuestion() {
    if (qIndex < questionSet!.questions.length - 1) {
      setState(() => qIndex++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Results(
            score: score,
            total: questionSet!.questions.length,
            questions: questionSet!.questions,
            userAnswers: userAnswers,
          ),
        ),
      );
    }
  }

  void _previousQuestion() {
    if (qIndex > 0) {
      setState(() => qIndex--);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (questionSet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.quizTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final q = questionSet!.questions[qIndex];
    final optionKeys = q.options.keys.toList();
    final selectedOption = userAnswers[qIndex];

    return Scaffold(
      appBar: AppBar(title: Text(widget.quizTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${qIndex + 1} / ${questionSet!.questions.length}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            Text(
              q.question,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),


            ...List.generate(optionKeys.length, (i) {
              final key = optionKeys[i];

              Color bgColor = Colors.deepPurple;

              if (selectedOption != null) {
                if (key == q.answer) {
                  bgColor = Colors.green; // correct
                } else if (key == selectedOption &&
                    selectedOption != q.answer) {
                  bgColor = Colors.red; // wrong selected
                } else {
                  bgColor = Colors.grey; // other options
                }
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: bgColor,
                    disabledBackgroundColor: bgColor,
                  ),

                  onPressed: selectedOption == null
                      ? () => _selectOption(key)
                      : null,

                  child: Text(
                    "$key. ${q.options[key]}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            }),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: qIndex > 0 ? _previousQuestion : null,
                  child: const Text("Back"),
                ),
                ElevatedButton(
                  onPressed: _nextQuestion,
                  child: Text(
                    qIndex == questionSet!.questions.length - 1
                        ? "Finish"
                        : "Next",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
