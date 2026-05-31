import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class ChooseTechnicianController extends GetxController {
  final args = Get.arguments;

  late String category;
  late String description;
  late String locationAddress;
  late double latitude;
  late double longitude;
  RxList technicians = [].obs;
  RxBool isLoading = false.obs;
  RxString selectedTechnicianId = ''.obs;

  Future<void> getTechnicians() async {
    try {
      isLoading.value = true;
       // print(category);
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('role', isEqualTo: 'Technician')
          .where('category', isEqualTo: category)
          .get();
      // print(snapshot.docs.length);
      technicians.value = snapshot.docs;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  RxString selectedFilter = 'Recommended'.obs;

  void changeFilter(String filter) {
    selectedFilter.value = filter;

    if (filter == 'Rating') {
      technicians.sort((a, b) {
        final aData = a.data();
        final bData = b.data();

        return (bData['rating'] ?? 0).compareTo(aData['rating'] ?? 0);
      });
    }

    if (filter == 'Distance') {
      technicians.sort((a, b) {
        final aData = a.data();
        final bData = b.data();

        return (aData['distance'] ?? 0).compareTo(bData['distance'] ?? 0);
      });
    }

    if (filter == 'Price') {
      technicians.sort((a, b) {
        final aData = a.data();
        final bData = b.data();

        return (aData['price'] ?? 0).compareTo(bData['price'] ?? 0);
      });
    }
  }
  Future<void> confirmTechnician() async {
    if (selectedTechnicianId.value.isEmpty){
      Get.snackbar('Error', "please select a technician");
      return;
    }
    try{
    isLoading.value=true;
    final uid = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance.collection('requests').add({
      'customerId': uid,
      'technicianId': selectedTechnicianId.value,
      'category': category,
      'title': category,
      'description': description,
      'locationAddress': locationAddress,
      'latitude': latitude,
      'longitude': longitude,
      'status': 'Pending',
      'requestCode':
      '#SR-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      'createdAt': FieldValue.serverTimestamp(),
    });
    
    Get.snackbar('Success', 'Request sent successfuly');
    Get.offAllNamed('/customerhome');
    }catch(e){
      Get.snackbar('Error', e.toString());
    }finally{
      isLoading.value=false;
    }
  }

  @override
  void onInit() {
    super.onInit();

    category = args['category'];
    description = args['description'];
    locationAddress = args['locationAddress'];
    latitude = args['latitude'];
    longitude = args['longitude'];

    getTechnicians();
  }
}