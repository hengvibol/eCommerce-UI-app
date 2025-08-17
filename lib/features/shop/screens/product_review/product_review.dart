import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/features/shop/screens/product_review/widgets/rating_barindicator.dart';
import 'package:exapp/features/shop/screens/product_review/widgets/rating_progressindicator.dart';
import 'package:exapp/features/shop/screens/product_review/widgets/user_review_card.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';

class ProductReviewScreen extends StatelessWidget {
  const ProductReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ExAppBar(title: Text('Review & Ratings'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ExSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Ratings & review are  verified and are from people who use the same type of device that you use.",
              ),
              SizedBox(height: ExSizes.spaceBtwItems),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      '4.8',
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                  ),
                  Expanded(
                    flex: 7,
                    child: Column(
                      children: [
                        RatingProgressIndicator(text: '5', value: 0.5),
                        RatingProgressIndicator(text: '4', value: 0.4),
                        RatingProgressIndicator(text: '3', value: 0.3),
                        RatingProgressIndicator(text: '2', value: 0.2),
                        RatingProgressIndicator(text: '1', value: 0.1),
                      ],
                    ),
                  ),
                ],
              ),
              //   Rating Bar
              RatingBarIndicators(rate: 3.5),
              SizedBox(height: ExSizes.spaceBtwItems),
              //   User Rating Card
              UserReviewCard(),
              SizedBox(height: ExSizes.spaceBtwItems),
              UserReviewCard(),
              SizedBox(height: ExSizes.spaceBtwItems),
              UserReviewCard(),
            ],
          ),
        ),
      ),
    );
  }
}
