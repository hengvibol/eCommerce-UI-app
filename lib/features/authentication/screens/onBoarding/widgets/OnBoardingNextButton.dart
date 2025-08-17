import 'package:exapp/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/device/device_utility.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Positioned(
      right: ExSizes.defaultSpace,
      bottom: ExDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        onPressed: () => OnBoardingController.instance.nextPage(),
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          backgroundColor: dark ? ExColors.primary : Colors.black,
        ),
        child: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
