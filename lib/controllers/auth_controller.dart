import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final RxBool isLoading = false.obs;

  StreamSubscription<AuthState>? _authSub;

  @override
  void onInit() {
    super.onInit();
    _authSub = _client.auth.onAuthStateChange.listen((data) {
      final session = data.session;
      if (session == null) {
        Get.offAllNamed(AppRoutes.login);
      } else {
        Get.offAllNamed(AppRoutes.home);
      }
    });
  }

  @override
  void onClose() {
    _authSub?.cancel();
    super.onClose();
  }

  Future<void> signIn({required String email, required String password}) async {
    if (email.isEmpty || password.isEmpty) return;
    try {
      isLoading.value = true;
      await _client.auth.signInWithPassword(email: email, password: password);
    } on AuthException catch (e) {
      Get.snackbar(
        'Login failed',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Login failed',
        'Unexpected error occurred',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String username,
  }) async {
    if (email.isEmpty || password.isEmpty || username.isEmpty) return;
    try {
      isLoading.value = true;
      final response = await _client.auth.signUp(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user != null) {
        await _client.from('profiles').insert({
          'id': user.id,
          'username': username,
          'bio': '',
          'avatar_url': null,
        });
        await _client.auth.signInWithPassword(email: email, password: password);
      }
    } on AuthException catch (e) {
      Get.snackbar(
        'Signup failed',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      print(e);
    } catch (e) {
      Get.snackbar(
        'Signup failed',
        'Unexpected error occurred',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}
