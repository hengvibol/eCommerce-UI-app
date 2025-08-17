import 'package:carousel_slider/carousel_slider.dart';
import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/products/product_card_vertical.dart';
import 'package:exapp/features/shop/screens/all_products/all_products.dart';
import 'package:exapp/features/shop/screens/brand/all_brand.dart';
import 'package:exapp/features/shop/screens/cart/cart.dart';
import 'package:exapp/features/shop/screens/home/widgets/slideshow.dart';
import 'package:exapp/features/shop/screens/sub_category/sub_categories.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/container/circularContainer.dart';
import '../../../../common/widgets/container/indicator_container.dart';
import '../../../../common/widgets/container/primary_header_container.dart';
import '../../../../common/widgets/container/search_container.dart';
import '../../../../common/widgets/image_text_widgets/vertical_image_text.dart';
import '../../../../common/widgets/images/rounded_image.dart';
import '../../../../common/widgets/texts/section_heading.dart';

var cat = [
  'assets/images/brand/apple.png',
  'assets/images/brand/Nike.png',
  'assets/images/brand/samsung.png',
  'assets/images/brand/apple.png',
  'assets/images/brand/Nike.png',
  'assets/images/brand/samsung.png',
  'assets/images/brand/apple.png',
  'assets/images/brand/Nike.png',
  'assets/images/brand/samsung.png',
];
var product = [
  'assets/images/products/phone1.png',
  'assets/images/products/phone2.png',
  'assets/images/products/phone3.png',
  'assets/images/products/phone4.png',
  'assets/images/products/sheos3.png',
  'assets/images/products/shoes2.png',
  'assets/images/products/shoes2.png',
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ExPrimaryHeaderContainer(
              child: Column(
                children: [
                  //-------- Appbar------------
                  ExAppBar(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Good day for shopping",
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium!.apply(color: ExColors.grey),
                        ),
                        Text(
                          "Heng Vibol",
                          style: Theme.of(context).textTheme.headlineSmall!
                              .apply(color: ExColors.white),
                        ),
                      ],
                    ),
                    actions: [
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () => Get.to(() => CartScreen()),
                            icon: const Icon(
                              Iconsax.shopping_bag,
                              color: ExColors.white,
                            ),
                          ),
                          Positioned(
                            right: 0,
                            child: Container(
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                color: ExColors.warning,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Center(
                                child: Text(
                                  '3',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.labelLarge!.apply(
                                    color: ExColors.white,
                                    fontSizeFactor: 0.8,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  //-----  Search ------
                  ExSearchContainer(text: 'Search in Store'),
                  SizedBox(height: 20),
                  //   -------- Categories ---------
                  Padding(
                    padding: const EdgeInsets.only(left: ExSizes.defaultSpace),
                    child: Column(
                      children: [
                        // Heading
                        ExSectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        const SizedBox(height: 20),
                        //   Categories
                        SizedBox(
                          height: 80,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: cat.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final cate = cat[index];
                              return ExVerticaImageText(
                                image: cate,
                                backgroundColor:
                                    dark ? ExColors.dark : ExColors.white,
                                title: 'Shoes',
                                onTap:
                                    () => Get.to(() => const SubCategories()),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            //   ----- Body --------
            Padding(
              padding: const EdgeInsets.all(ExSizes.defaultSpace),
              child: Column(
                children: [
                  SlideShow(),
                  SizedBox(height: 20),
                  ExSectionHeading(
                    title: 'Popular Products',
                    onPressed: () => Get.to(() => AllProductsScreen()),
                  ),
                  const SizedBox(height: ExSizes.spaceBtwItems),
                  // Card Product
                  GridView.builder(
                    itemCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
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
          ],
        ),
      ),
    );
  }
}
