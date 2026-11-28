import 'package:flutter/material.dart';

import '../data/exam_data.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams];

    sortedExams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    const burgundy = Color.fromARGB(255, 128, 0, 32);

    return Scaffold(
      backgroundColor: Colors.red.shade50,

      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 236036',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
        ),
        backgroundColor: burgundy,
        foregroundColor: Colors.white,
        elevation: 4,
        centerTitle: true,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExamDetailsScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          Container(
            margin: const EdgeInsets.only(bottom: 16, top: 8),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
            decoration: BoxDecoration(
              color: burgundy,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: burgundy.withOpacity(0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.school, color: Colors.white, size: 21),

                const SizedBox(width: 10),

                Text(
                  'Вкупно испити: ${sortedExams.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
