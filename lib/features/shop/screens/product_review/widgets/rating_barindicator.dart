import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';

class RatingBarIndicators extends StatelessWidget {
  const RatingBarIndicators({super.key, required this.rate});

  final double rate;
  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: rate,
      itemSize: 25,
      unratedColor: ExColors.grey,
      itemBuilder:
          (context, index) =>
              const Icon(Iconsax.star1, color: ExColors.primary),
    );
  }
}
