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
    required this.questionsUrl, required String quizId,
  });

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  QuestionSet? questionSet;
  int qIndex = 0;
  int score = 0;
  bool answered = false;
  String selectedOption = "";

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
    });
  }

  void _selectOption(String key) {
    if (answered) return;

    final q = questionSet!.questions[qIndex];
    if (key == q.answer) score++;

    setState(() {
      selectedOption = key;
      answered = true;
    });
  }

  void _nextQuestion() {
    if (qIndex < questionSet!.questions.length - 1) {
      setState(() {
        qIndex++;
        answered = false;
        selectedOption = "";
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Results(
            score: score,
            total: questionSet!.questions.length,
          ),
        ),
      );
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
    final optionKeys = q.options.keys.toList(); // A, B, C, D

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

            /// ✅ OPTIONS FROM MAP
            ...List.generate(optionKeys.length, (i) {
              final key = optionKeys[i];
              Color color = Colors.deepPurple;

              if (answered) {
                if (key == q.answer) {
                  color = Colors.green;
                } else if (key == selectedOption) {
                  color = Colors.red;
                } else {
                  color = Colors.grey;
                }
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                  ),
                  onPressed: () => _selectOption(key),
                  child: Text(
                    "$key. ${q.options[key]}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              );
            }),

            const Spacer(),

            Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(
                onPressed: answered ? _nextQuestion : null,
                child: Text(
                  qIndex == questionSet!.questions.length - 1
                      ? "Finish"
                      : "Next",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
