import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/common/widgets/custom_shapes/curved_edges_widget.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/features/shop/screens/product_detail/widgets/bottom_add_cart.dart';
import 'package:exapp/features/shop/screens/product_detail/widgets/choiceChip.dart';
import 'package:exapp/features/shop/screens/product_review/product_review.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ExCurvedEdgeWidget(
              child: Container(
                color: dark ? ExColors.darkerGrey : ExColors.light,
                child: Stack(
                  children: [
                    // Main Image----------------
                    SizedBox(
                      height: 400,
                      child: Padding(
                        padding: const EdgeInsets.all(
                          ExSizes.productImageRadius * 2,
                        ),
                        child: Center(
                          child: Image(
                            image: AssetImage(
                              'assets/images/products/sheos3.png',
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Slide show Image---------------
                    Positioned(
                      right: 0,
                      bottom: 30,
                      left: ExSizes.defaultSpace,
                      child: SizedBox(
                        height: 80,
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder:
                              (context, index) =>
                                  const SizedBox(width: ExSizes.spaceBtwItems),
                          itemCount: 6,
                          separatorBuilder:
                              (context, index) => Container(
                                width: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: ExColors.grey,
                                  border: Border.all(color: ExColors.primary),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image(
                                    image: AssetImage(
                                      'assets/images/products/sheos3.png',
                                    ),
                                  ),
                                ),
                              ),
                        ),
                      ),
                    ),
                    //   AppBar--------------
                    ExAppBar(
                      showBackArrow: true,
                      actions: [Icon(Iconsax.heart5, color: Colors.red)],
                    ),
                  ],
                ),
              ),
            ),

            //   Product Detail---------------
            Padding(
              padding: const EdgeInsets.only(
                left: ExSizes.defaultSpace,
                bottom: ExSizes.defaultSpace,
                right: ExSizes.defaultSpace,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Iconsax.star5, color: Colors.amber),
                          SizedBox(width: ExSizes.defaultSpace / 2),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '5.0',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                TextSpan(text: '(230)'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Button Share----------------
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.share, size: ExSizes.md),
                      ),
                    ],
                  ),
                  //   Price & Sale Price ---------------
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ExSizes.sm,
                          vertical: ExSizes.xs,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.amber,
                        ),
                        child: Text(
                          '20%',
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge!.apply(color: ExColors.black),
                        ),
                      ),
                      SizedBox(width: ExSizes.spaceBtwItems),
                      Text(
                        '\$250',
                        style: Theme.of(context).textTheme.titleSmall!.apply(
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      SizedBox(width: ExSizes.spaceBtwItems),
                      Text(
                        '\$270',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ],
                  ),
                  SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                  //   Title---------
                  Text(
                    'Green & Red Nike Brand.',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                  Row(
                    children: [
                      Text(
                        'Status',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SizedBox(width: ExSizes.spaceBtwItems),
                      Text(
                        'In Stock',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                  // Brand--------------
                  Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Image(
                          image: AssetImage('assets/images/brand/Nike.png'),
                          color: dark ? ExColors.light : ExColors.dark,
                        ),
                      ),
                      SizedBox(width: ExSizes.spaceBtwItems / 1.5),
                      Text(
                        'Nike',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: Theme.of(context).textTheme.bodyLarge!.apply(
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
                  // Colors----------------
                  SizedBox(height: ExSizes.spaceBtwItems),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExSectionHeading(title: 'Color', showActionButton: false),
                      SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                      Wrap(
                        spacing: 8,
                        children: [
                          ExChoiceChip(
                            text: 'Green',
                            selected: true,
                            onSelected: (value) {},
                          ),
                          ExChoiceChip(
                            text: 'Red',
                            selected: false,
                            onSelected: (value) {},
                          ),
                          ExChoiceChip(
                            text: 'Yellow',
                            selected: false,
                            onSelected: (value) {},
                          ),
                          ExChoiceChip(
                            text: 'Black',
                            selected: false,
                            onSelected: (value) {},
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Size-------------------
                  SizedBox(height: ExSizes.spaceBtwItems),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExSectionHeading(title: 'Size', showActionButton: false),
                      SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                      Wrap(
                        spacing: 8,
                        children: [
                          ExChoiceChip(
                            text: 'EU 32',
                            selected: true,
                            onSelected: (value) {},
                          ),
                          ExChoiceChip(
                            text: 'EU 34',
                            selected: false,
                            onSelected: (value) {},
                          ),
                          ExChoiceChip(
                            text: 'EU 36',
                            selected: false,
                            onSelected: (value) {},
                          ),
                          ExChoiceChip(
                            text: 'EU 38',
                            selected: false,
                            onSelected: (value) {},
                          ),
                        ],
                      ),
                    ],
                  ),
                  //   Checkout Button------------------
                  SizedBox(height: ExSizes.spaceBtwItems),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('Checkout'),
                    ),
                  ),
                  //   Description ------------------
                  SizedBox(height: ExSizes.spaceBtwItems),
                  ExSectionHeading(
                    title: 'Description',
                    showActionButton: false,
                  ),
                  SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                  ReadMoreText(
                    'This is a product description for blue Nike Sleeve less vest. There are more things that can be added but I This is a product description for blue Nike Sleeve less vest',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: ' Show more',
                    trimExpandedText: ' Less',
                    moreStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                    lessStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Divider(),
                  SizedBox(height: ExSizes.spaceBtwItems),
                  // Review---------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ExSectionHeading(
                        title: 'Reviews(200)',
                        showActionButton: false,
                      ),
                      IconButton(
                        onPressed: () => Get.to(() => ProductReviewScreen()),
                        icon: Icon(Iconsax.arrow_right_3),
                      ),
                    ],
                  ),
                  //   Bottom add to cart-----------------
                  SizedBox(height: ExSizes.spaceBtwItems),
                  BottomToAddCart(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
