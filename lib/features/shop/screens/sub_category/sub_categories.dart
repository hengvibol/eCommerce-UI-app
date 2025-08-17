import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/images/rounded_image.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/features/shop/screens/sub_category/widgets/product_card_horizontal.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SubCategories extends StatelessWidget {
  const SubCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ExAppBar(title: Text('Sports'), showBackArrow: true),
      body: Padding(
        padding: const EdgeInsets.all(ExSizes.defaultSpace),
        child: Column(
          children: [
            // Banner-------------
            ExRoundedImage(
              imageUrl: 'assets/images/banner1.png',
              width: double.infinity,
              applyImageRadius: true,
            ),
            SizedBox(height: ExSizes.spaceBtwSections),

            //   Sub Categories ---------------
            Column(
              children: [
                //   Heading
                ExSectionHeading(title: 'Sport Shirts', onPressed: () {}),
                SizedBox(height: ExSizes.spaceBtwSections / 2),

                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    itemCount: 3,
                    scrollDirection: Axis.horizontal,
                    separatorBuilder:
                        (context, index) =>
                            SizedBox(height: ExSizes.spaceBtwItems),
                    itemBuilder:
                        (context, index) => Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: ProductCardHorizontal(),
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
