import 'package:flutter/material.dart';
import 'questionset.dart';

class Results extends StatelessWidget {
  final int score;
  final int total;
  final List<Question> questions;
  final List<String?> userAnswers;

  const Results({
    super.key,
    required this.score,
    required this.total,
    required this.questions,
    required this.userAnswers,
  });

  @override
  Widget build(BuildContext context) {
    final attemptedIndexes = <int>[];
    for (int i = 0; i < userAnswers.length; i++) {
      if (userAnswers[i] != null) {
        attemptedIndexes.add(i);
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Result")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              "Score : $score / ${attemptedIndexes.length}",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: attemptedIndexes.length,
                itemBuilder: (context, i) {
                  final index = attemptedIndexes[i];
                  final q = questions[index];
                  final userAns = userAnswers[index]!;
                  final isCorrect = userAns == q.answer;

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Q${index + 1}. ${q.question}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),

                          Text(
                            "Your Answer : $userAns",
                            style: TextStyle(
                              color:
                              isCorrect ? Colors.green : Colors.red,
                            ),
                          ),

                          Text(
                            "Correct Answer : ${q.answer}",
                            style: const TextStyle(
                              color: Colors.green,
                            ),
                          ),

                          Align(
                            alignment: Alignment.centerRight,
                            child: Icon(
                              isCorrect
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color:
                              isCorrect ? Colors.green : Colors.red,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}
