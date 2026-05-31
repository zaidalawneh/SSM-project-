import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/controllers/choose_technician_controller.dart';
import 'package:my/pages/request/fillterchips.dart';

class ChooseTechnician extends StatelessWidget {
  ChooseTechnician({super.key});

  final ChooseTechnicianController controller =
  Get.put(ChooseTechnicianController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Technician'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.technicians.isEmpty) {
          return const Center(
            child: Text('No technicians found'),
          );
        }

        return Column(
          children: [
            Padding(padding: EdgeInsets.symmetric(horizontal: 16),
            child: TechnicianFilterChips(),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.technicians.length,
                itemBuilder: (context, index) {
                  final tech = controller.technicians[index];
                  final data = tech.data();

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),

                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person),
                      ),

                      title: Text(data['fullName'] ?? 'Technician'),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(data['category'] ?? ''),

                          const SizedBox(height: 4),

                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 16,
                              ),

                              const SizedBox(width: 4),

                              Text(
                                '${data['rating'] ?? 0}',
                              ),

                              const SizedBox(width: 12),

                              const Icon(
                                Icons.location_on_outlined,
                                color: Colors.grey,
                                size: 16,
                              ),

                              const SizedBox(width: 4),

                              Text(
                                '${data['distance'] ?? 0} km',
                              ),
                            ],
                          ),
                        ],
                      ),

                      trailing: Obx(() => Radio<String>(
                        value: tech.id,
                        groupValue: controller.selectedTechnicianId.value,
                        onChanged: (value) {
                          controller.selectedTechnicianId.value = value!;
                        },
                      ))
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: SizedBox(
                width: double.infinity,
                child: Obx(() {
                  return ElevatedButton(
                    onPressed:
                    controller.selectedTechnicianId.value.isEmpty
                        ? null
                        : controller.confirmTechnician,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: const Text('Continue'),
                  );
                }),
              ),
            ),
          ],
        );
      }),
    );
  }
}