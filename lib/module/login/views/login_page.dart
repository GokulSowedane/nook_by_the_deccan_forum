import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/constants/images.dart';
import 'package:nook_by_the_deccan_forum/module/login/controller/login_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: Image(image: AssetImage(nookLogo)),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Center(
              child: Image(
                width: size.width * 0.7,
                fit: BoxFit.fitWidth,
                image: const AssetImage(introductionImage),
              ),
            ),
            const SizedBox(height: 40),
            const Center(
              child: Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Text(
                  "Connect, plan, and attend\nevents together!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.0, 0, 16, 0),
                child: Text(
                  """ Experience events to the fullest with our app! Our platform\n helps you connect with like-minded people and plan group\n outings to attend events together.  """,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF978f80),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Obx(
                () =>
                    controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : ElevatedButton.icon(
                          style: TextButton.styleFrom(
                            elevation: 10,
                            minimumSize: const Size(200, 50),
                            maximumSize: const Size(200, 50),
                            backgroundColor: ColorConstant.nookBlue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          icon: Image.asset(
                            'assets/google logo.png',
                            height: 20,
                            width: 20,
                          ),
                          onPressed: () async {
                            await controller.signInWithGoogle(context);
                          },
                          label: const Text("Sign in with Google"),
                        ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
