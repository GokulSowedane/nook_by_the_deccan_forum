import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/theme/theme_data.dart';
import 'package:nook_by_the_deccan_forum/global%20bindings/global_binding.dart';
import 'package:nook_by_the_deccan_forum/routes/app_pages.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class NookApp extends StatelessWidget {
  const NookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: themeData,

      debugShowCheckedModeBanner: false,
      initialBinding: GlobalBindings(), // Load all initial dependencies

      initialRoute: AppRoutes.initial,
      getPages: AppPages.routes,

      themeMode: ThemeMode.system, // Optional: handle system theme
    );
  }
}
