import 'package:flutter/material.dart';

class EvidenceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isDashed;
  final VoidCallback onTap;

  const EvidenceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.isDashed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        height: 90,
        width: 90,

        decoration: BoxDecoration(
          color: isDashed ? Colors.transparent : const Color(0xFFF1F5F9),

          borderRadius: BorderRadius.circular(18),

          border: Border.all(
            color: const Color(0xFFD6DCE5),
            width: 1.5,
            style: isDashed ? BorderStyle.solid : BorderStyle.none,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF94A3B8), size: 28),

            const SizedBox(height: 6),

            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
