import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SingleAddress extends StatelessWidget {
  const SingleAddress({super.key, required this.selectedAddress});

  final bool selectedAddress;
  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: ExSizes.spaceBtwItems),
      padding: EdgeInsets.all(ExSizes.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: selectedAddress ? ExColors.secondary : Colors.transparent,
        border: Border.all(
          color:
              selectedAddress
                  ? Colors.transparent
                  : dark
                  ? ExColors.darkerGrey
                  : ExColors.grey,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle : null,
              color:
                  selectedAddress
                      ? dark
                          ? ExColors.light
                          : ExColors.dark
                      : null,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Jonh Bol',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: ExSizes.sm / 2),
              Text(
                '(+885)97 46 999 83',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: ExSizes.sm / 2),
              Text(
                '098, Neak Von , PhnomPenh tulKok,Boung Ti Pi',
                softWrap: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
