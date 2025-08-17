import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:exapp/features/shop/screens/checkout/success.dart';
import 'package:exapp/features/shop/screens/checkout/widgets/building_address.dart';
import 'package:exapp/features/shop/screens/checkout/widgets/building_amount.dart';
import 'package:exapp/features/shop/screens/checkout/widgets/building_payment.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/images/rounded_image.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: ExAppBar(title: Text('Order Review'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: ExSizes.defaultSpace,
            right: ExSizes.defaultSpace,
          ),
          child: Column(
            children: [
              CartItems(showAddRemoveButtons: false),
              SizedBox(height: ExSizes.spaceBtwSections),

              //Coupon TextField
              ExRoundedContainer(
                showBorder: true,
                backgroundColor: dark ? ExColors.dark : ExColors.white,
                padding: EdgeInsets.only(
                  top: ExSizes.sm,
                  bottom: ExSizes.sm,
                  right: ExSizes.sm,
                  left: ExSizes.md,
                ),
                child: Row(
                  children: [
                    Flexible(
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Have a promo code? Enter here ',
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 80,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          foregroundColor:
                              dark
                                  ? ExColors.white.withOpacity(0.5)
                                  : ExColors.dark.withOpacity(0.5),
                          backgroundColor: ExColors.grey.withOpacity(0.5),
                          side: BorderSide(
                            color: ExColors.grey.withOpacity(0.5),
                          ),
                        ),
                        child: Text('Apply'),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ExSizes.spaceBtwItems),
              //   Building Section
              ExRoundedContainer(
                showBorder: true,
                backgroundColor: dark ? ExColors.dark : ExColors.white,
                padding: EdgeInsets.all(ExSizes.md),
                child: Column(
                  children: [
                    BuildingAmount(),
                    Divider(),
                    SizedBox(height: ExSizes.spaceBtwItems),
                    BuildingPayment(),
                    SizedBox(height: ExSizes.spaceBtwItems),
                    BuildingAddress(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(ExSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(() => SuccessScreen()),
          child: Text('Payment'),
        ),
      ),
    );
  }
}
