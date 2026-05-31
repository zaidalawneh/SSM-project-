import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class Technicianhomecontroller extends GetxController {
  RxString fullName = ''.obs;
  RxBool isLoading = true.obs;
  RxBool isOnline = true.obs;
  RxInt newRequestsCount = 0.obs;
  RxList technicianRequests = [].obs;
  Rxn<DocumentSnapshot> activeRequest = Rxn<DocumentSnapshot>();

  Future<void> getUserData() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      fullName.value = userDoc['fullName'];
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void getNewRequestsCount() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    FirebaseFirestore.instance
        .collection('requests')
        .where('technicianId', isEqualTo: uid)
        .where('status', isEqualTo: 'Pending')
        .snapshots()
        .listen((snapshot) {
          newRequestsCount.value = snapshot.docs.length;
        });
  }

  void getTechnicianRequests() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    FirebaseFirestore.instance
        .collection('requests')
        .where('technicianId', isEqualTo: uid)
        .where('status', isEqualTo: 'Pending')
        .snapshots()
        .listen((snapshot) {
          technicianRequests.value = snapshot.docs;
        });
  }

  Future<void> acceptRequest(String requestId) async {
    await FirebaseFirestore.instance
        .collection('requests')
        .doc(requestId)
        .update({'status': 'Active', 'jobStage': 'On The Way'});

    technicianRequests.removeWhere((doc) => doc.id == requestId);
    newRequestsCount.value = technicianRequests.length;

    Get.snackbar('Success', 'Request accepted');
  }

  Future<void> declineRequest(String requestId) async {
    await FirebaseFirestore.instance
        .collection('requests')
        .doc(requestId)
        .update({'status': 'Declined'});

    technicianRequests.removeWhere((doc) => doc.id == requestId);
    newRequestsCount.value = technicianRequests.length;

    Get.snackbar('Done', 'Request declined');
  }

  void getActiveJob() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    FirebaseFirestore.instance
        .collection('requests')
        .where('technicianId', isEqualTo: uid)
        .where('status', isEqualTo: 'Active')
        .snapshots()
        .listen((snapshot) {
          if (snapshot.docs.isNotEmpty) {
            activeRequest.value = snapshot.docs.first;
          } else {
            activeRequest.value = null;
          }
        });
  }

  Future<void> updateJobStage(String requestId, String stage) async {
    await FirebaseFirestore.instance
        .collection('requests')
        .doc(requestId)
        .update({'jobStage': stage});

    update();
  }

  Future<void> completeJob(String requestId) async {
    await FirebaseFirestore.instance
        .collection('requests')
        .doc(requestId)
        .update({'jobStage': 'Completed', 'status': 'Completed'});

    Get.snackbar('Success', 'Job marked as completed');
  }

  @override
  void onInit() {
    super.onInit();
    getUserData();
    getNewRequestsCount();
    getTechnicianRequests();
    getActiveJob();
  }
}
