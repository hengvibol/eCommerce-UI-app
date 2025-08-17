import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/products/short_table_product.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: ExAppBar(title: Text('Nike'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ExSizes.defaultSpace),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(ExSizes.sm),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ExSizes.cardRadiusLg),
                  color: Colors.transparent,
                  border: Border.all(color: ExColors.borderPrimary),
                ),
                child: Row(
                  children: [
                    // Icon---------
                    Flexible(
                      child: Container(
                        width: 56,
                        height: 56,
                        padding: EdgeInsets.all(ExSizes.sm),
                        decoration: BoxDecoration(
                          color: dark ? ExColors.black : ExColors.white,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Image(
                          image: AssetImage('assets/images/brand/Nike.png'),
                          color: dark ? ExColors.white : ExColors.dark,
                        ),
                      ),
                    ),
                    // Text-------
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Apple',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyLarge!.apply(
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
                          Text(
                            '2004 products',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge!.apply(
                              color: dark ? ExColors.white : ExColors.dark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              ShortTableProduct(),
            ],
          ),
        ),
      ),
    );
  }
}
