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
  String notice = 'Loading news...';

  @override
  void initState() {
    super.initState();
    _loadExamlistThenSubjects();
  }

  Future<void> _loadExamlistThenSubjects() async {
    final nRemote = await Utilities.downloadJson(
      'https://sundarampal.github.io/myjsonfiles/examlist.json',
    );

    if (!mounted) return;
    setState(() {
      examlist = nRemote is List ? nRemote : [];
      notice = examlist.isEmpty ? 'Failed to load examlist.' : 'Loading subjects...';
    });

    final sRemote = await Utilities.downloadJson(
      'https://sundarampal.github.io/myjsonfiles/subject_2.0.json',
    );

    if (!mounted) return;
    setState(() {
      subjects = sRemote is List ? sRemote : [];
      notice = subjects.isEmpty ? 'Failed to load subjects.' : '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final examlistWidgets = Utilities.examlistWidgets(examlist, context);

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
            /// 🔵 PROFILE CARD
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    /// ✅ IMAGE (100% WORKING)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Image.asset(
                        'assets/sundram2.png',
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.person, size: 70);
                        },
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

            const SizedBox(height: 8),

            if (notice.isNotEmpty)
              Text(
                notice,
                style: const TextStyle(color: Colors.green),
              ),

            Expanded(
              child: ListView(
                children: [
                  ...examlistWidgets,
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
