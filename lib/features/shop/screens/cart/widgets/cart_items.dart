import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/images/rounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 2,
      itemBuilder:
          (context, index) => const SizedBox(height: ExSizes.spaceBtwSections),
      separatorBuilder:
          (context, index) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Image--------
                  ExRoundedImage(
                    width: 80,
                    height: 80,
                    padding: EdgeInsets.all(ExSizes.sm),
                    imageUrl: 'assets/images/products/phone1.png',
                    backgroundColor:
                        dark ? ExColors.darkerGrey : ExColors.light,
                  ),
                  SizedBox(width: ExSizes.spaceBtwItems),
                  //   Title Price
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Apple',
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
                        // Title----------------
                        Flexible(
                          child: Text(
                            '16 Pro Max New',
                            style: Theme.of(context).textTheme.titleLarge,
                            maxLines: 1,
                          ),
                        ),
                        // Color & Size
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Color ',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              TextSpan(
                                text: 'Green ',
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              TextSpan(
                                text: 'Size ',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              TextSpan(
                                text: 'EU 32 ',
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                        if (showAddRemoveButtons)
                          SizedBox(height: ExSizes.spaceBtwItems),
                        if (showAddRemoveButtons)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color:
                                          dark
                                              ? ExColors.darkerGrey
                                              : ExColors.light,
                                    ),
                                    child: IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Iconsax.minus,
                                        color:
                                            dark
                                                ? ExColors.light
                                                : ExColors.dark,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: ExSizes.spaceBtwItems),
                                  Text(
                                    '4',
                                    style:
                                        Theme.of(context).textTheme.titleSmall,
                                  ),
                                  SizedBox(width: ExSizes.spaceBtwItems),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color:
                                          dark
                                              ? ExColors.darkerGrey
                                              : ExColors.primary,
                                    ),
                                    child: IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Iconsax.add,
                                        color:
                                            dark
                                                ? ExColors.light
                                                : ExColors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                "\$500",
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
    );
  }
}
