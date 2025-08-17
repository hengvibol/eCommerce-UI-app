import 'package:exapp/utils/constants/image_string.dart';
import 'package:exapp/utils/popups/full_screen_loader.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  //   Variables
  final email = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  Future<void> signup() async {
    try {
      //   Start Loading

      // FullScreenLoader.openLoadingDialog('We are processing your information..', );
    } catch (e) {}
  }
}
