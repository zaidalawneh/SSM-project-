import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/controllers/tracking_controller.dart';
import 'package:my/pages/homepages/cutomerhomewidgets.dart/customer_bottom_nav.dart';

class TrackingPage extends StatelessWidget {
  TrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final String requestId = args['requestId']?.toString() ?? '';

    if (requestId.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text('Invalid Request ID', style: TextStyle(fontSize: 16)),
        ),
      );
    }

    if (!Get.isRegistered<TrackingController>(tag: requestId)) {
      Get.lazyPut(
        () => TrackingController(requestId: requestId),
        tag: requestId,
        fenix: true,
      );
    }

    final controller = Get.find<TrackingController>(tag: requestId);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      bottomNavigationBar: const CustomerBottomNav(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Obx(() {
          final code =
              controller.requestData.value?['requestCode'] ?? '#SR-0000';

          return Text(
            'Tracking $code',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          );
        }),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final tech = controller.technicianData.value;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _MapSection(),

              const SizedBox(height: 16),

              if (tech != null) _TechnicianCard(tech: tech),

              const SizedBox(height: 20),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              _StatusTimeline(controller: controller),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// MAP SECTION
// ─────────────────────────────────────────────────────────────

class _MapSection extends StatelessWidget {
  const _MapSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      color: const Color(0xFFE8EFF7),
      child: Stack(
        children: [
          CustomPaint(
            painter: _DottedLinePainter(),
            size: Size(MediaQuery.of(context).size.width, 200),
          ),

          const Positioned(
            left: 40,
            bottom: 60,
            child: _MapPin(color: Color(0xFF2563EB), icon: Icons.person),
          ),

          const Positioned(
            right: 60,
            top: 50,
            child: _MapPin(color: Colors.green, icon: Icons.build),
          ),

          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.access_time, size: 14, color: Color(0xFF2563EB)),
                  SizedBox(width: 4),
                  Text(
                    'ETA 12 min',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final Color color;
  final IconData icon;

  const _MapPin({required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 6),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2563EB).withOpacity(0.5)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(70, size.height - 60)
      ..cubicTo(
        size.width * 0.3,
        size.height - 20,
        size.width * 0.6,
        30,
        size.width - 70,
        68,
      );

    _drawDashedPath(canvas, path, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const dashLength = 8.0;
    const gapLength = 6.0;

    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      double distance = 0;

      while (distance < metric.length) {
        final end = (distance + dashLength).clamp(0.0, metric.length);

        canvas.drawPath(metric.extractPath(distance, end), paint);

        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

// ─────────────────────────────────────────────────────────────
// TECHNICIAN CARD
// ─────────────────────────────────────────────────────────────

class _TechnicianCard extends StatelessWidget {
  final Map<String, dynamic> tech;

  const _TechnicianCard({required this.tech});

  @override
  Widget build(BuildContext context) {
    final name = tech['fullName'] ?? 'Technician';
    final rating = tech['rating'] ?? 0;
    final category = tech['category'] ?? 'Specialist';

    final initial = name.toString().isNotEmpty
        ? name.toString()[0].toUpperCase()
        : 'T';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.orange.shade400,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFF0F172A),
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 14),

                    const SizedBox(width: 4),

                    Text(
                      '$rating · $category',
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Row(
            children: [
              _ActionButton(icon: Icons.phone_outlined, onTap: () {}),

              const SizedBox(width: 8),

              _ActionButton(icon: Icons.chat_bubble_outline, onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFEFF6FF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: const Color(0xFF2563EB), size: 20),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// STATUS TIMELINE
// ─────────────────────────────────────────────────────────────

class _StatusTimeline extends StatelessWidget {
  final TrackingController controller;

  const _StatusTimeline({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: List.generate(controller.stages.length, (index) {
          final isCompleted = controller.isStageCompleted(index);

          final isActive = controller.isStageActive(index);

          final isLast = index == controller.stages.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  _StageIcon(isCompleted: isCompleted, isActive: isActive),

                  if (!isLast)
                    Container(
                      width: 2,
                      height: 44,
                      color: isCompleted
                          ? const Color(0xFF2563EB)
                          : Colors.grey.shade300,
                    ),
                ],
              ),

              const SizedBox(width: 14),

              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.stages[index],
                      style: TextStyle(
                        fontWeight: isActive || isCompleted
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 15,
                        color: isActive || isCompleted
                            ? const Color(0xFF0F172A)
                            : Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      isCompleted
                          ? 'Completed'
                          : isActive
                          ? 'In Progress'
                          : 'Pending',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _StageIcon extends StatelessWidget {
  final bool isCompleted;
  final bool isActive;

  const _StageIcon({required this.isCompleted, required this.isActive});

  @override
  Widget build(BuildContext context) {
    if (isCompleted) {
      return Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          color: Color(0xFF2563EB),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, color: Colors.white, size: 15),
      );
    }

    if (isActive) {
      return Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF2563EB), width: 2),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Color(0xFF2563EB),
              shape: BoxShape.circle,
            ),
          ),
        ),
      );
    }

    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300, width: 2),
        shape: BoxShape.circle,
      ),
    );
  }
}
