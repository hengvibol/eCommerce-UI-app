import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/products/short_table_product.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/features/shop/screens/brand/brand_products.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

import '../../../../utils/constants/colors.dart';

class AllBrandScreen extends StatelessWidget {
  const AllBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: ExAppBar(title: Text('Brand'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ExSizes.defaultSpace),
          child: Column(
            children: [
              ExSectionHeading(title: 'Brands', showActionButton: false),
              SizedBox(height: ExSizes.spaceBtwItems),

              //   Brands
              GridView.builder(
                itemCount: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: ExSizes.gridViewSpacing,
                  crossAxisSpacing: ExSizes.gridViewSpacing,
                  mainAxisExtent: 80,
                ),
                itemBuilder:
                    (context, index) => GestureDetector(
                      onTap: () => Get.to(() => BrandProducts()),
                      child: Container(
                        padding: EdgeInsets.all(ExSizes.sm),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            ExSizes.cardRadiusLg,
                          ),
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
                                  image: AssetImage(
                                    'assets/images/brand/Nike.png',
                                  ),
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
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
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
                                      color:
                                          dark ? ExColors.white : ExColors.dark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
