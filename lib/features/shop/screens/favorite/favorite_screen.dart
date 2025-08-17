import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/products/product_card_vertical.dart';
import 'package:exapp/features/shop/screens/home/home_sreen.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/helper_functions.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: ExAppBar(
        title: Text(
          'Wishlist',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Iconsax.add,
              color: dark ? ExColors.white : ExColors.black,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ExSizes.defaultSpace),
          child: Column(
            children: [
              GridView.builder(
                itemCount: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: ExSizes.gridViewSpacing,
                  crossAxisSpacing: ExSizes.gridViewSpacing,
                  mainAxisExtent: 288,
                ),
                itemBuilder: (context, index) => ExProductCardVertical(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
