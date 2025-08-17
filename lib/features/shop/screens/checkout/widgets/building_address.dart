import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BuildingAddress extends StatelessWidget {
  const BuildingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExSectionHeading(
          title: 'Shopping Address',
          buttonTitle: 'Change',
          showActionButton: true,
          onPressed: () {},
        ),
        Text('Heng Vibol', style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: ExSizes.spaceBtwItems / 2),
        Row(
          children: [
            Icon(Icons.phone, color: Colors.grey, size: 16),
            SizedBox(width: ExSizes.spaceBtwItems / 2),
            Text(
              '+885 97-46-999-83',
              style: Theme.of(context).textTheme.bodyMedium,
              softWrap: true,
            ),
          ],
        ),
        SizedBox(height: ExSizes.spaceBtwItems / 2),
        Row(
          children: [
            Icon(Iconsax.global, color: Colors.grey, size: 16),
            SizedBox(width: ExSizes.spaceBtwItems / 2),
            Text(
              'Khan TulKuk, Boung Kok II PhnomPenh',
              style: Theme.of(context).textTheme.bodyMedium,
              softWrap: true,
            ),
          ],
        ),
      ],
    );
  }
}
