// core/utils/safe_controller_mixin.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Mixin to provide safe TextEditingController management
/// Prevents "TextEditingController was used after being disposed" errors
mixin SafeControllerMixin on GetxController {
  bool _isDisposed = false;

  /// Check if the controller is still valid (not disposed)
  bool get isControllerValid => !_isDisposed;

  /// Check if the controller has been disposed
  bool get isDisposed => _isDisposed;

  @override
  void onInit() {
    super.onInit();
    _isDisposed = false;
  }

  @override
  void onClose() {
    _isDisposed = true;
    super.onClose();
  }

  /// Safely dispose a TextEditingController
  void safeDisposeController(TextEditingController controller) {
    if (controller.hasListeners) {
      controller.removeListener(() {});
    }
    controller.dispose();
  }

  /// Safely update an observable value only if controller is not disposed
  void safeUpdate<T>(Rx<T> observable, T value) {
    if (!_isDisposed) {
      observable.value = value;
    }
  }

  /// Safely call a function only if controller is not disposed
  void safeCall(VoidCallback callback) {
    if (!_isDisposed) {
      callback();
    }
  }

  /// Safely call an async function only if controller is not disposed
  Future<T?> safeCallAsync<T>(Future<T> Function() callback) async {
    if (!_isDisposed) {
      return await callback();
    }
    return null;
  }
}
