// core/widgets/safe_controller_wrapper.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/utils/safe_controller_mixin.dart';

/// A widget wrapper that safely handles controller state
/// Prevents errors when controllers are disposed
class SafeControllerWrapper<T extends GetxController> extends StatelessWidget {
  final T controller;
  final Widget Function(T controller) builder;
  final Widget? fallback;

  const SafeControllerWrapper({
    super.key,
    required this.controller,
    required this.builder,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Check if controller is still registered and valid
      if (!Get.isRegistered<T>()) {
        return fallback ?? const Center(child: CircularProgressIndicator());
      }

      // Check if controller implements SafeControllerMixin and is disposed
      if (controller is SafeControllerMixin &&
          (controller as SafeControllerMixin).isDisposed) {
        return fallback ?? const Center(child: CircularProgressIndicator());
      }

      return builder(controller);
    });
  }
}

/// A simpler version for basic controller safety checks
class SafeControllerCheck extends StatelessWidget {
  final GetxController controller;
  final Widget child;
  final Widget? fallback;

  const SafeControllerCheck({
    super.key,
    required this.controller,
    required this.child,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    if (controller is SafeControllerMixin &&
        (controller as SafeControllerMixin).isDisposed) {
      return fallback ?? const SizedBox.shrink();
    }

    return child;
  }
}
