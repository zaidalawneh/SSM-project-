import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/pages/homepages/technicianhomepagewidgets/technicianhomenavbar.dart';
import '../../controllers/technicianhomecontroller.dart';

class TechnicianHome extends StatelessWidget {
  TechnicianHome({Key? key}) : super(key: key);
  final Technicianhomecontroller controller = Get.put(
    Technicianhomecontroller(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      bottomNavigationBar: TechnicianBottomNav(
        currentIndex: 0,
        onTap: (index) {},
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 20,
            end: 20,
            top: 25,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'Welcome,',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),

                      const SizedBox(height: 4),

                      Obx(
                        () => Text(
                          '${controller.fullName.value} 👋',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Obx(() {
                    return Column(
                      children: [
                        Text(
                          controller.isOnline.value ? 'Online' : 'Offline',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),

                        Switch(
                          value: controller.isOnline.value,
                          onChanged: (value) {
                            controller.isOnline.value = value;
                          },

                          activeColor: Colors.white,
                          activeTrackColor: Colors.green,

                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: Colors.grey,
                        ),
                      ],
                    );
                  }),
                ],
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Text(
                          'JOBS',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '5',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          'EARNINGS',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '200\$',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          'RATING',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '4.8',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Obx(() {
                if (controller.activeRequest.value == null) {
                  return const SizedBox();
                }

                final request = controller.activeRequest.value!;

                final data = request.data() as Map<String, dynamic>;

                return GestureDetector(
                  onTap: () {
                    Get.toNamed('/activejob', arguments: request);
                  },

                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Row(
                      children: [
                        const Icon(Icons.work, color: Colors.white),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                'Active Job',
                                style: TextStyle(color: Colors.white70),
                              ),

                              Text(
                                data['title'] ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                );
              }),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Incoming Requests',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Obx(() {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEAEA),
                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: Text(
                        '${controller.newRequestsCount.value} NEW',
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    );
                  }),
                ],
              ),
              SizedBox(height: 10),
              Expanded(
                child: Obx(() {
                  if (controller.technicianRequests.isEmpty) {
                    return const Center(child: Text('No requests yet'));
                  }

                  return ListView.builder(
                    itemCount: controller.technicianRequests.length,
                    itemBuilder: (context, index) {
                      final request = controller.technicianRequests[index];

                      final data = request.data();

                      return InkWell(
                        onTap: () {
                          Get.toNamed('/requestdetails', arguments: request);
                        },
                        child: Card(
                          margin: const EdgeInsets.only(bottom: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: const Color(0xFFEFF6FF),
                                      child: Icon(
                                        Icons.home_repair_service_outlined,
                                        color: Colors.blue,
                                      ),
                                    ),

                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data['title'] ?? 'Request',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Text(
                                            data['locationAddress'] ?? '',
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: data['status'] == 'Accepted'
                                            ? Colors.green.shade100
                                            : data['status'] == 'Declined'
                                            ? Colors.red.shade100
                                            : Colors.orange.shade100,

                                        borderRadius: BorderRadius.circular(20),
                                      ),

                                      child: Text(
                                        data['status'] ?? 'Pending',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: data['status'] == 'Accepted'
                                              ? Colors.green
                                              : data['status'] == 'Declined'
                                              ? Colors.red
                                              : Colors.orange,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                Text(
                                  data['description'] ?? '',
                                  style: const TextStyle(color: Colors.black87),
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    const Icon(Icons.attach_money, size: 18),
                                    Text('${data['price'] ?? 0} JOD'),

                                    const SizedBox(width: 20),

                                    const Icon(
                                      Icons.category_outlined,
                                      size: 18,
                                    ),
                                    Text(data['category'] ?? ''),
                                  ],
                                ),

                                const SizedBox(height: 16),

                                if ((data['status'] ?? 'Pending') == 'Pending')
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          onPressed: () {
                                            controller.declineRequest(
                                              request.id,
                                            );
                                          },
                                          child: const Text('Decline'),
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () {
                                            controller.acceptRequest(
                                              request.id,
                                            );
                                          },
                                          child: const Text('Accept'),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
