import 'package:exapp/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/device/device_utility.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:exapp/utils/constants/colors.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final dark = ExHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: ExDeviceUtils.getBottomNavigationBarHeight() + 25,
      left: ExSizes.defaultSpace,

      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: ExColors.dark,
          dotHeight: 7,
        ),
      ),
    );
  }
}
