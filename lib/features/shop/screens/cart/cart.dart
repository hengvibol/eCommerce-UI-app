import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/images/rounded_image.dart';
import 'package:exapp/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:exapp/features/shop/screens/checkout/checkout.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: ExAppBar(title: Text('Cart'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: ExSizes.defaultSpace,
            right: ExSizes.defaultSpace,
          ),
          child: CartItems(showAddRemoveButtons: true),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(ExSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(() => CheckoutScreen()),
          child: Text('Checkout \$500'),
        ),
      ),
    );
  }
}
