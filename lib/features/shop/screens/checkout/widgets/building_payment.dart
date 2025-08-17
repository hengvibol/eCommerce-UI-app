import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildingPayment extends StatelessWidget {
  const BuildingPayment({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        ExSectionHeading(
          title: 'Payment Method',
          buttonTitle: 'Change',
          showActionButton: true,
          onPressed: () {},
        ),
        Row(
          children: [
            ExRoundedContainer(
              width: 60,
              height: 40,
              backgroundColor: dark ? ExColors.dark : ExColors.white,
              padding: EdgeInsets.all(ExSizes.sm),
              child: const Image(
                image: AssetImage('assets/images/payment/ABA.png'),
              ),
            ),
            SizedBox(height: ExSizes.spaceBtwItems / 2),
            Text('ABA', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ],
    );
  }
}
