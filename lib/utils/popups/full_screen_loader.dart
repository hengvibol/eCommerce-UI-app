import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FullScreenLoader {
  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder:
          (context) => PopScope(
            canPop: false,
            child: Container(
              color:
                  ExHelperFunctions.isDarkMode(Get.context!)
                      ? ExColors.dark
                      : ExColors.white,
              width: double.infinity,
              height: double.infinity,
              child: Column(children: [const SizedBox(height: 250)]),
            ),
          ),
    );
  }

  static stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}
