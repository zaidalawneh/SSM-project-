import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class TrackingController extends GetxController {
  final String requestId;

  TrackingController({required this.requestId});

  Rxn<Map<String, dynamic>> requestData = Rxn();
  Rxn<Map<String, dynamic>> technicianData = Rxn();
  RxBool isLoading = true.obs;

  final List<String> stages = [
    'Accepted',
    'On the way',
    'In progress',
    'Evidence uploaded',
    'Supervisor approval',
  ];

  @override
  void onInit() {
    super.onInit();
    listenToRequest();
  }

  void listenToRequest() {
    FirebaseFirestore.instance
        .collection('requests')
        .doc(requestId)
        .snapshots()
        .listen((snapshot) async {
          if (!snapshot.exists) return;

          final data = snapshot.data()!;
          requestData.value = data;

          final techId = data['technicianId'];
          if (techId != null && technicianData.value == null) {
            final techDoc = await FirebaseFirestore.instance
                .collection('users')
                .doc(techId)
                .get();
            if (techDoc.exists) {
              technicianData.value = techDoc.data();
            }
          }

          isLoading.value = false;
        });
  }

  int get currentStageIndex {
    final stage = requestData.value?['jobStage'] ?? '';
    final idx = stages.indexOf(stage);
    if (requestData.value?['status'] == 'Active') {
      if (idx == -1) return 0;
      return idx + 1;
    }
    return 0;
  }

  bool isStageCompleted(int index) => index < currentStageIndex;
  bool isStageActive(int index) => index == currentStageIndex;
}
