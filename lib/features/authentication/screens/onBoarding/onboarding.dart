import 'package:exapp/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:exapp/features/authentication/screens/onBoarding/widgets/OnBoardingDotNavigation.dart';
import 'package:exapp/features/authentication/screens/onBoarding/widgets/OnBoardingNextButton.dart';
import 'package:exapp/features/authentication/screens/onBoarding/widgets/OnBoardingSkip.dart';
import 'package:exapp/features/authentication/screens/onBoarding/widgets/OnboardingPage.dart';

import 'package:exapp/utils/constants/image_string.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/device/device_utility.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnboardingPage(
                image: ExImages.onBoardingImage1,
                title: "Explore a wide range of products",
                subtitle:
                    "Explore a wide range of products at your fingertips. QuickMart offers an extensive collection to suit your needs",
              ),
              OnboardingPage(
                image: ExImages.onBoardingImage2,
                title: "Explore a wide range of products",
                subtitle:
                    "Explore a wide range of products at your fingertips. QuickMart offers an extensive collection to suit your needs",
              ),
              OnboardingPage(
                image: ExImages.onBoardingImage3,
                title: "Explore a wide range of products",
                subtitle:
                    "Explore a wide range of products at your fingertips. QuickMart offers an extensive collection to suit your needs",
              ),
            ],
          ),

          const OnBoardingSkip(),

          const OnBoardingDotNavigation(),

          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
