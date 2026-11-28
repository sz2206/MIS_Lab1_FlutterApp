import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());

    const burgundy = Color.fromARGB(255, 128, 0, 32);
    const grey = Colors.grey;

    final Color cardColor = isPast ? grey : burgundy;

    return Card(
      color: cardColor,
      elevation: 5,
      shadowColor: cardColor.withOpacity(0.4),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.school, color: Colors.white, size: 27),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      exam.subject,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white70,
                    size: 16,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildInfoRow(
                Icons.calendar_month,
                '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
              ),

              const SizedBox(height: 8),

              _buildInfoRow(
                Icons.access_time,
                '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
              ),

              const SizedBox(height: 8),

              _buildInfoRow(Icons.location_on, exam.rooms.join(', ')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white70, size: 19),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
