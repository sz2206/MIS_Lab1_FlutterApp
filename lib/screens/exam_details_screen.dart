import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);

    final bool isPast = difference.isNegative;

    final int days = difference.inDays.abs();
    final int hours = difference.inHours.abs() % 24;

    const burgundy = Color.fromARGB(255, 128, 0, 32);
    const grey = Colors.grey;

    final Color mainColor = isPast ? grey : burgundy;

    return Scaffold(
      backgroundColor: Colors.red.shade50,

      appBar: AppBar(
        title: const Text(
          'Детали за испит',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: mainColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: mainColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.school, color: Colors.white, size: 45),

                  const SizedBox(height: 20),

                  const Text(
                    'ПРЕДМЕТ',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    exam.subject,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  if (!isPast) ...[
                    const SizedBox(height: 18),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.event_available,
                            color: Colors.white,
                            size: 17,
                          ),

                          SizedBox(width: 7),

                          Text(
                            'Претстоен испит',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              'Информации за испитот',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: burgundy,
              ),
            ),

            const SizedBox(height: 15),

            _buildDetailCard(
              icon: Icons.calendar_month,
              title: 'Датум',
              value:
                  '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
              isPast: isPast,
            ),

            const SizedBox(height: 12),

            _buildDetailCard(
              icon: Icons.access_time,
              title: 'Време',
              value:
                  '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
              isPast: isPast,
            ),

            const SizedBox(height: 12),

            _buildDetailCard(
              icon: Icons.location_on,
              title: 'Локација',
              value: exam.rooms.join(', '),
              isPast: isPast,
            ),

            const SizedBox(height: 28),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: isPast ? Colors.grey.shade300 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Icon(
                    isPast ? Icons.history : Icons.hourglass_bottom,
                    size: 35,
                    color: isPast ? Colors.grey.shade700 : burgundy,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    isPast ? 'Испитот е завршен' : '$days дена, $hours часа',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: isPast ? Colors.grey.shade800 : burgundy,
                    ),
                  ),

                  if (!isPast) ...[
                    const SizedBox(height: 6),

                    const Text(
                      'Преостанато време до испитот',
                      style: TextStyle(color: burgundy, fontSize: 13),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
    required bool isPast,
  }) {
    const burgundy = Color.fromARGB(255, 128, 0, 32);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isPast ? Colors.grey.shade300 : Colors.red.shade50,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: isPast ? Colors.grey : burgundy, size: 24),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    color: burgundy,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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
