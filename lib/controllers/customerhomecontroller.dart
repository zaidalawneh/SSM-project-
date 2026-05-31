import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class CustomerHomeController extends GetxController {
  RxString fullName = ''.obs;
  RxBool isLoading = true.obs;
  RxList recentRequests = [].obs;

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

  Future<void> getRecentRequests() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;

      FirebaseFirestore.instance
          .collection('requests')
          .where('customerId', isEqualTo: uid)
          .where('status', whereIn: ['Pending', 'Active'])
          .orderBy('createdAt', descending: true)
          .limit(2)
          .snapshots()
          .listen((snapshot) {
            recentRequests.value = snapshot.docs;
          });
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();
    getUserData();
    getRecentRequests();
  }
}
