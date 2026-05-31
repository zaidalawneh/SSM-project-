import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';


class CreateRequestController extends GetxController {
  RxString selectedCategory = ''.obs;
  RxString address = ''.obs;
  RxDouble latitude = 0.0.obs;
  RxDouble longitude = 0.0.obs;

  RxBool isLoading = false.obs;
  RxBool isGettingLocation = false.obs;

  final descriptionController = TextEditingController();

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  Future<void> getCurrentLocation() async {
    try {
      isGettingLocation.value = true;

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar('Location Error', 'Please enable location services');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        Get.snackbar('Location Error', 'Location permission denied');
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final place = placemarks.first;

      address.value = '${place.subLocality}, ${place.locality}';
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isGettingLocation.value = false;
    }
  }

  Future<void> createRequest() async {
    if (selectedCategory.value.isEmpty) {
      Get.snackbar('Error', 'Please select a category');
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please write a description');
      return;
    }

    if (address.value.isEmpty) {
      Get.snackbar('Error', 'Please get your location');
      return;
    }

    Get.toNamed('/choosetechnician', arguments: {
      'category': selectedCategory.value,
      'description': descriptionController.text.trim(),
      'locationAddress': address.value,
      'latitude': latitude.value,
      'longitude': longitude.value,
    });
  }

  @override
  void onClose() {
    descriptionController.dispose();
    super.onClose();
  }
}
