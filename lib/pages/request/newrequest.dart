import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/controllers/create_request_controller.dart';
import 'package:my/pages/request/evidence_card.dart';
import 'package:my/pages/request/service_categories.dart';
import 'package:my/pages/request/service_category_card.dart';

class NewRequest extends StatelessWidget {
  NewRequest({Key? key}) : super(key: key);
  final CreateRequestController controller = Get.put(CreateRequestController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('New Request')),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 20, end: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'step 1 of 4',
                style: TextStyle(color: Colors.grey[900], fontSize: 15),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 10, bottom: 10),

                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 5,
                        color: const Color.fromARGB(255, 1, 66, 139),
                      ),
                    ),
                    SizedBox(width: 2),
                    Expanded(
                      child: Divider(
                        thickness: 5,
                        color: const Color.fromARGB(255, 1, 66, 139),
                      ),
                    ),
                    SizedBox(width: 2),
                    Expanded(child: Divider(thickness: 5, color: Colors.grey)),
                    SizedBox(width: 2),
                    Expanded(child: Divider(thickness: 5, color: Colors.grey)),
                  ],
                ),
              ),
              Text(
                'Add evidence',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  EvidenceCard(
                    icon: Icons.photo_outlined,
                    title: 'Photo',
                    isDashed: true,
                    onTap: () {},
                  ),

                  EvidenceCard(
                    icon: Icons.videocam_outlined,
                    title: 'Video',
                    isDashed: true,
                    onTap: () {},
                  ),

                  EvidenceCard(
                    icon: Icons.mic_none,
                    title: 'Voice',
                    isDashed: true,
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Service category',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: serviceCategories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.8,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final category = serviceCategories[index];
                  final title = category['title'] as String;

                  return Obx(
                    () => ServiceCategoryCard(
                      icon: category['icon'] as IconData,
                      title: title,
                      iconColor: category['iconColor'] as Color,
                      backgroundColor: category['bgColor'] as Color,
                      isSelected: controller.selectedCategory.value == title,
                      onTap: () {
                        controller.selectCategory(title);
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              Text(
                'Description',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: TextField(
                  controller: controller.descriptionController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: 'Write a detailed description of the issue',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Location',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 10),
              Obx(() {
                return GestureDetector(
                  onTap: controller.getCurrentLocation,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: Color(0xFF2563EB),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Location',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                controller.address.value,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        controller.isGettingLocation.value
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(
                                Icons.chevron_right,
                                color: Colors.grey,
                              ),
                      ],
                    ),
                  ),
                );
              }),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.createRequest,
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Continue'),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
