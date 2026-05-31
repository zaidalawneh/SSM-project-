import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/controllers/customerhomecontroller.dart';
import 'package:my/pages/homepages/cutomerhomewidgets.dart/category_card.dart';
import 'package:my/pages/homepages/cutomerhomewidgets.dart/customer_bottom_nav.dart';
import 'package:my/pages/homepages/cutomerhomewidgets.dart/recent_request_card.dart';

class CustomerHome extends StatelessWidget {
  CustomerHome({super.key});

  final CustomerHomeController controller = Get.put(CustomerHomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      bottomNavigationBar: const CustomerBottomNav(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 20,
            end: 20,
            top: 25,
          ),
          child: SingleChildScrollView(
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
                          'Hello,',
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

                    Row(
                      children: [
                        Material(
                          color: Colors.transparent,

                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),

                            onTap: () {},

                            child: Container(
                              padding: const EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),

                              child: const Icon(
                                Icons.notifications_none,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Obx(() {
                          String firstLetter = 'U';

                          if (controller.fullName.value.isNotEmpty) {
                            firstLetter = controller.fullName.value[0]
                                .toUpperCase();
                          }

                          return Container(
                            height: 45,
                            width: 45,

                            decoration: const BoxDecoration(
                              color: Color(0xFF2563EB),
                              shape: BoxShape.circle,
                            ),

                            child: Center(
                              child: Text(
                                firstLetter,

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Search services...',

                    prefixIcon: const Icon(Icons.search),

                    filled: true,
                    fillColor: Colors.white,

                    contentPadding: const EdgeInsets.symmetric(vertical: 16),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB),
                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need a technician fast?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Book trusted technicians in minutes.',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See all',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF2563EB),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CategoryCard(
                      icon: Icons.build,
                      title: 'AC',
                      iconColor: Colors.blue,
                      backgroundColor: const Color(0xFFEFF6FF),
                      onTap: () {
                        Get.toNamed('/newrequest');
                      },
                    ),
                    CategoryCard(
                      icon: Icons.water_drop_outlined,
                      title: 'Plumbing',
                      iconColor: Colors.cyan,
                      backgroundColor: const Color(0xFFF0FDFA),
                      onTap: () {
                        Get.toNamed('/newrequest');
                      },
                    ),
                    CategoryCard(
                      icon: Icons.bolt,
                      title: 'Electricity',
                      iconColor: Colors.orange,
                      backgroundColor: const Color(0xFFFFF7ED),
                      onTap: () {
                        Get.toNamed('/newrequest');
                      },
                    ),
                    CategoryCard(
                      icon: Icons.auto_awesome,
                      title: 'Cleaning',
                      iconColor: Colors.green,
                      backgroundColor: const Color(0xFFF0FDF4),
                      onTap: () {
                        Get.toNamed('/newrequest');
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent requests',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF2563EB),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Obx(() {
                  if (controller.recentRequests.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: Center(
                        child: Text(
                          'No recent requests yet',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: controller.recentRequests.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;

                      return GestureDetector(
                        onTap: () {
                          Get.toNamed(
                            '/tracking',
                            arguments: {'requestId': doc.id},
                          );
                        },
                        child: RecentRequestCard(
                          title:
                              data['title'] ??
                              data['category'] ??
                              'Service Request',
                          code: data['requestCode'] ?? '#SR-0000',
                          time: 'Just now',
                          status: data['status'] ?? 'Pending',
                          statusColor: const Color(0xFF2563EB),
                          statusBgColor: const Color(0xFFEFF6FF),
                        ),
                      );
                    }).toList(),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
