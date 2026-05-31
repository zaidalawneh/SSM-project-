import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/controllers/choose_technician_controller.dart';

class TechnicianFilterChips extends StatelessWidget {
  TechnicianFilterChips({super.key});

  final ChooseTechnicianController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            filterChip('Recommended'),
            filterChip('Price'),
            filterChip('Rating'),
            filterChip('Distance'),
            filterChip('Available'),
          ],
        ),
      );
    });
  }

  Widget filterChip(String title) {
    final isSelected = controller.selectedFilter.value == title;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(60),
        ),
        backgroundColor: Colors.grey.shade100,
        selectedColor: Colors.blue.shade200,
        labelStyle: TextStyle(
          color: isSelected ? Colors.blue.shade700 : Colors.black87,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
        label: Text(title),
        selected: isSelected,
        onSelected: (_) {
          controller.changeFilter(title);
        },
      ),
    );
  }
}