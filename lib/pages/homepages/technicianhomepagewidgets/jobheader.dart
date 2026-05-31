import 'package:flutter/material.dart';

class JobHeaderCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const JobHeaderCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data['requestCode'] ?? '#SR-0000',
            style: const TextStyle(
              color: Color(0xFF2563EB),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            data['title'] ?? 'Service Request',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 4),

          Text(
            data['locationAddress'] ?? '',
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
