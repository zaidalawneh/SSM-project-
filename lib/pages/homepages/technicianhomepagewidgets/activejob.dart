import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/controllers/technicianhomecontroller.dart';
import 'package:my/pages/homepages/technicianhomepagewidgets/jobheader.dart';
import 'package:my/pages/homepages/technicianhomepagewidgets/status.dart';

class ActiveJobPage extends StatelessWidget {
  ActiveJobPage({super.key});
  final Technicianhomecontroller controller =
      Get.find<Technicianhomecontroller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(title: const Text('Active job'), centerTitle: true),
      body: Obx(() {
        final request = controller.activeRequest.value;

        if (request == null) {
          return const Center(child: Text('No Active Job'));
        }
        final data = request.data() as Map<String, dynamic>;
        final currentStage = data['jobStage'] ?? 'On The Way';
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              JobHeaderCard(data: data),

              const SizedBox(height: 24),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Update status',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),

              const SizedBox(height: 12),

              StatusStepTile(
                title: 'On The Way',
                subtitle: 'Tap when started',

                isActive: currentStage == 'On The Way',

                onTap: () {
                  controller.updateJobStage(request.id, 'On The Way');
                },
              ),

              StatusStepTile(
                title: 'Arrived',
                subtitle: 'Technician arrived',

                isActive: currentStage == 'Arrived',

                onTap: () {
                  controller.updateJobStage(request.id, 'Arrived');
                },
              ),

              StatusStepTile(
                title: 'Working',
                subtitle: 'Work in progress',

                isActive: currentStage == 'Working',

                onTap: () {
                  controller.updateJobStage(request.id, 'Working');
                },
              ),

              StatusStepTile(
                title: 'Completed',
                subtitle: 'Job completed',

                isActive: currentStage == 'Completed',

                onTap: () {
                  controller.updateJobStage(request.id, 'Completed');
                },
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.completeJob(request.id);
                  },
                  child: const Text('Mark as completed'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
