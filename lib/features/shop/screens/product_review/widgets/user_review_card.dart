import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/features/shop/screens/product_review/widgets/rating_barindicator.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

import '../../../../../utils/constants/sizes.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // profile
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage('assets/images/girl-profile.png'),
                ),
                SizedBox(width: ExSizes.spaceBtwItems),
                Text('Ny Jonh', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),
        SizedBox(height: ExSizes.spaceBtwItems),
        //   Rating
        Row(
          children: [
            RatingBarIndicators(rate: 2.5),
            SizedBox(width: ExSizes.spaceBtwItems),
            Text('10 Oct 2025', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: ExSizes.spaceBtwItems),
        ReadMoreText(
          'This is a product description for blue Nike Sleeve less vest. There are more things that can be added but I This is a product description for blue Nike Sleeve less vest',
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimCollapsedText: ' Show more',
          trimExpandedText: ' Less',
          moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: ExSizes.spaceBtwItems),
        ExRoundedContainer(
          backgroundColor: dark ? ExColors.darkerGrey : ExColors.grey,
          child: Padding(
            padding: const EdgeInsets.all(ExSizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ex Online',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '10 Oct 2025',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                SizedBox(height: ExSizes.spaceBtwItems),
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
              ],
            ),
          ),
        ),
      ],
    );
  }
}
