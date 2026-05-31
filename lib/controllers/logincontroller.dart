import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Logincontroller extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  RxBool isLoading = false.obs;
  RxBool isFormValid = false.obs;

  void checkForm() {
    isFormValid.value =
        emailController.text.isNotEmpty && passwordController.text.isNotEmpty;
  }

  Future<void> login() async {
    try {
      isLoading.value = true;

      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final uid = credential.user!.uid;

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      final role = userDoc['role'];

      if (role == 'Customer' && !credential.user!.emailVerified) {
        await FirebaseAuth.instance.signOut();

        Get.snackbar('Verify Email', 'Please verify your email first');
        return;
      }

      Get.snackbar('Success', 'Log in Successful');

      if (role == 'Customer') {
        Get.offAllNamed('/customerhome');
      } else if (role == 'Technician') {
        Get.offAllNamed('/technicianhome');
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? 'Login Failed');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null) {
      emailController.text = args['email'] ?? '';
      passwordController.text = args['password'] ?? '';
      checkForm();
    }

    emailController.addListener(checkForm);
    passwordController.addListener(checkForm);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();

    super.onClose();
  }
}
