import 'package:exapp/utils/constants/sizes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildingAmount extends StatelessWidget {
  const BuildingAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Subtotal', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$2500', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: ExSizes.spaceBtwItems / 2),
        //   Shopping Free
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Shopping Free',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text('\$2.0', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: ExSizes.spaceBtwItems / 2),
        //   Tax Free
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tax', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$2.0', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: ExSizes.spaceBtwItems / 2),
        //   Total Order
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Order Total', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$1500.0', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ],
    );
  }
}
