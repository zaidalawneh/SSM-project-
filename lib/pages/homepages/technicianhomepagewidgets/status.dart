import 'package:flutter/material.dart';

class StatusStepTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isActive;
  final VoidCallback? onTap;

  StatusStepTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2563EB) : Colors.white,

          borderRadius: BorderRadius.circular(18),
        ),

        child: Row(
          children: [
            CircleAvatar(
              radius: 16,

              backgroundColor: isActive
                  ? Colors.white
                  : const Color(0xFFEAFBF3),

              child: Icon(
                isActive ? Icons.tag : Icons.check_circle_outline,

                size: 18,

                color: isActive ? const Color(0xFF2563EB) : Colors.green,
              ),
            ),

            const SizedBox(width: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.black,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  subtitle,

                  style: TextStyle(
                    color: isActive ? Colors.white70 : Colors.grey,

                    fontSize: 12,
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
