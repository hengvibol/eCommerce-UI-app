import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BottomToAddCart extends StatelessWidget {
  const BottomToAddCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ExSizes.defaultSpace,
        vertical: ExSizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: dark ? ExColors.darkerGrey : ExColors.light,
        borderRadius: BorderRadius.circular(ExSizes.cardRadiusLg),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color:
                      dark
                          ? ExColors.darkGrey
                          : ExColors.darkerGrey.withOpacity(0.5),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Iconsax.minus, color: ExColors.white),
                ),
              ),
              SizedBox(width: ExSizes.spaceBtwItems),
              Text('4', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(width: ExSizes.spaceBtwItems),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: dark ? ExColors.dark : ExColors.black,
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Iconsax.add, color: ExColors.white),
                ),
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(ExSizes.md),
              backgroundColor: ExColors.black,
              side: BorderSide(color: ExColors.black),
            ),
            onPressed: () {},
            child: Text('Add To Cart'),
          ),
        ],
      ),
    );
  }
}
