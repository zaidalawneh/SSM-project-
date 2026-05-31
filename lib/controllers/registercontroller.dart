import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Registercontroller extends GetxController {
  RxString selectedRole = ''.obs;
  RxBool isChecked = false.obs;
  RxBool isFormValid = false.obs;
  RxBool isLoading = false.obs;

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  void checkForm() {
    isFormValid.value =
        selectedRole.value.isNotEmpty &&
        fullNameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        phoneController.text.length == 10 &&
        passwordController.text.isNotEmpty &&
        isChecked.value;
  }

  Future<void> createAccount() async {
    try {
      isLoading.value = true;

      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      final uid = userCredential.user!.uid;
      await userCredential.user!.sendEmailVerification();

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'fullName': fullNameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'role': selectedRole.value,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Get.snackbar('Verify Email', 'Verification link sent to your email');
      Get.offNamed(
        '/login',
        arguments: {
          'email': emailController.text.trim(),
          'password': passwordController.text.trim(),
        },
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        Get.snackbar('Error', 'This email is already registered');
      } else if (e.code == 'invalid-email') {
        Get.snackbar('Error', 'Invalid email address');
      } else if (e.code == 'weak-password') {
        Get.snackbar('Error', 'Password is too weak');
      } else {
        Get.snackbar('Error', e.message ?? 'Registration failed');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();

    fullNameController.addListener(checkForm);
    emailController.addListener(checkForm);
    phoneController.addListener(checkForm);
    passwordController.addListener(checkForm);
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
