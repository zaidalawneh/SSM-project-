import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/technicianhomecontroller.dart';

class RequestDetailsPage extends StatelessWidget {
  RequestDetailsPage({super.key});

  final Technicianhomecontroller controller =
      Get.find<Technicianhomecontroller>();

  @override
  Widget build(BuildContext context) {
    final request = Get.arguments;
    final data = request.data();

    return Scaffold(
      backgroundColor: Colors.white,

      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 25),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  controller.declineRequest(request.id);
                  Get.back();
                },
                icon: const Icon(Icons.close),
                label: const Text('Reject'),
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xFFF3F4F6),
                  foregroundColor: Colors.black87,
                  side: BorderSide.none,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: ElevatedButton.icon(
                onPressed: () async {
                  await controller.acceptRequest(request.id);
                  Get.offNamed('/activejob', arguments: request);
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Accept Job'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Request details',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customerCard(data),

            const SizedBox(height: 15),

            Row(
              children: [
                infoBox('SERVICE', data['category'] ?? 'Service'),
                const SizedBox(width: 8),
                infoBox('STATUS', data['status'] ?? 'Pending'),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                infoBox('PRICE', '${data['price'] ?? 0} \$'),
                const SizedBox(width: 8),
                infoBox('LOCATION', data['locationAddress'] ?? ''),
              ],
            ),

            const SizedBox(height: 15),

            const Text(
              'Description',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blueGrey[50],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                data['description'] ?? 'No description',
                style: const TextStyle(fontSize: 14),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Attached evidence',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [evidenceBox(), evidenceBox(), evidenceBox()],
            ),
          ],
        ),
      ),
    );
  }

  Widget customerCard(Map<String, dynamic> data) {
    return Container(
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.blueGrey[50],
      ),
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Colors.lightBlue,
            child: Text(
              'C',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'Customer',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text('Request owner', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),

          IconButton(onPressed: () {}, icon: const Icon(Icons.phone)),
        ],
      ),
    );
  }

  Widget infoBox(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        height: 65,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: const TextStyle(fontSize: 12)),
            Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

class evidenceBox extends StatelessWidget {
  const evidenceBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95,
      width: 95,
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Center(child: Icon(Icons.image, color: Colors.grey)),
    );
  }
}
