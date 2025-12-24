import 'package:flutter/material.dart';
import 'package:quizapprepeattest/subject2.0.dart';
import 'package:quizapprepeattest/utilities.dart';

class Startpage extends StatefulWidget {
  const Startpage({super.key});

  @override
  State<Startpage> createState() => _StartpageState();
}

class _StartpageState extends State<Startpage> {
  List<dynamic> examlist = [];
  List<dynamic> subjects = [];
  String notice = 'Loading...';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final exams = await Utilities.downloadJson(
      'https://sundarampal.github.io/myjsonfiles/examlist.json',
    );

    final subs = await Utilities.downloadJson(
      'https://sundarampal.github.io/myjsonfiles/subject_2.0.json',
    );

    if (!mounted) return;

    setState(() {
      examlist = exams is List ? exams : [];
      subjects = subs is List ? subs : [];
      notice = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final examWidgets = Utilities.examlistWidgets(examlist, context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz App'),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: const Color(0xFFF2E9FE),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.grey.shade300,
                      backgroundImage: const NetworkImage(
                        'https://sundarampal.github.io/myjsonfiles/pic/sp.png',
                      ),
                    ),

                    const SizedBox(width: 12),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Sundram Pal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text('📞 9336158002, 9889935240'),
                        Text('📧 sundram2526@gmail.com'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Welcome to Quiz App',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            if (notice.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  notice,
                  style: const TextStyle(color: Colors.green),
                ),
              ),

            Expanded(
              child: ListView(
                children: [
                  ...examWidgets,
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: subjects.isEmpty
                        ? null
                        : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Subject(
                            subjects: subjects,
                            subject: null,
                          ),
                        ),
                      );
                    },
                    child: const Text('View Subjects'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
