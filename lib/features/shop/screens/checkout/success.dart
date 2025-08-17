import 'package:exapp/navigationMenu.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(
                top: ExSizes.appBarHeight,
                left: ExSizes.defaultSpace,
                right: ExSizes.defaultSpace,
                bottom: ExSizes.defaultSpace,
              ) *
              2,
          child: Column(
            children: [
              Image(
                image: AssetImage('assets/images/payment/pay-success.png'),
                width: ExHelperFunctions.screenWidth() * 0.6,
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              Text(
                'Payment Success!',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              Text(
                'Your Item will be shopped soon!',
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.offAll(() => const NavigationMenu()),
                  child: Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
