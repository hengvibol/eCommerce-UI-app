import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/common/widgets/images/rounded_image.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class ProductCardHorizontal extends StatelessWidget {
  const ProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Container(
      width: 310,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ExSizes.productImageRadius),
        color: dark ? ExColors.darkerGrey : ExColors.softGrey,
      ),
      child: Row(
        children: [
          // Thumbnail
          ExRoundedContainer(
            height: 120,
            padding: EdgeInsets.all(ExSizes.sm),
            backgroundColor: dark ? ExColors.dark : ExColors.light,
            child: Stack(
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: ExRoundedImage(
                    imageUrl: 'assets/images/products/sheos3.png',
                    applyImageRadius: true,
                  ),
                ),
                Positioned(
                  top: 12,
                  child: ExRoundedContainer(
                    radius: ExSizes.sm,

                    backgroundColor: ExColors.secondary.withOpacity(0.5),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ExSizes.sm,
                        vertical: ExSizes.xs,
                      ),
                      child: Text(
                        '25%',
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge!.apply(color: ExColors.black),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color:
                          dark
                              ? ExColors.black.withOpacity(0.9)
                              : ExColors.white.withOpacity(0.9),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Iconsax.heart5, color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
          ),

          //   Detail
          SizedBox(
            width: 172,
            child: Padding(
              padding: const EdgeInsets.only(top: ExSizes.sm, left: ExSizes.sm),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Green Nike Half Sleeves Shirt",
                        style: Theme.of(context).textTheme.labelMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        children: [
                          Text(
                            'Nike',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium!.apply(
                              color: dark ? ExColors.white : ExColors.dark,
                            ),
                          ),
                          SizedBox(width: ExSizes.xs),
                          Icon(
                            Iconsax.verify5,
                            color: ExColors.primary,
                            size: ExSizes.iConXs,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price
                      Flexible(
                        child: Text(
                          '\$250.0',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      //   Add to cart
                      Container(
                        decoration: BoxDecoration(
                          color: ExColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(ExSizes.cardRadiusMd),
                            bottomRight: Radius.circular(
                              ExSizes.productImageRadius,
                            ),
                          ),
                        ),
                        child: SizedBox(
                          width: ExSizes.iconLg * 1.2,
                          height: ExSizes.iconLg * 1.2,
                          child: Center(
                            child: Icon(Iconsax.add, color: ExColors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
