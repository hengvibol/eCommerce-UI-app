import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/appbar/tabbar.dart';
import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/common/widgets/container/search_container.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/features/shop/screens/brand/all_brand.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/products/product_card_vertical.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/device/device_utility.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: ExAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            Stack(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Iconsax.shopping_bag,
                    color: dark ? ExColors.white : ExColors.black,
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
                        style: Theme.of(context).textTheme.labelLarge!.apply(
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
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: dark ? Colors.transparent : ExColors.white,
                expandedHeight: 440,
                flexibleSpace: Padding(
                  padding: const EdgeInsets.all(ExSizes.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      SizedBox(height: ExSizes.spaceBtwItems),
                      //   Search Container--------------
                      Container(
                        width: ExDeviceUtils.getScreenWidth(),
                        padding: const EdgeInsets.all(ExSizes.md),
                        decoration: BoxDecoration(
                          color: dark ? ExColors.dark : ExColors.light,
                          borderRadius: BorderRadius.circular(
                            ExSizes.cardRadiusLg,
                          ),
                          border: Border.all(color: ExColors.grey),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Iconsax.search_normal,
                              color: ExColors.darkGrey,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Search in store',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: ExSizes.spaceBtwSections),

                      //   Feature Brand---------
                      ExSectionHeading(
                        title: 'Feature Brands',
                        onPressed: () => Get.to(() => AllBrandScreen()),
                      ),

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
                              mainAxisExtent: 80,
                            ),
                        itemBuilder:
                            (context, index) => Container(
                              padding: EdgeInsets.all(ExSizes.sm),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  ExSizes.cardRadiusLg,
                                ),
                                color: Colors.transparent,
                                border: Border.all(
                                  color: ExColors.borderPrimary,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Icon---------
                                  Flexible(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      padding: EdgeInsets.all(ExSizes.sm),
                                      decoration: BoxDecoration(
                                        color:
                                            dark
                                                ? ExColors.black
                                                : ExColors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Image(
                                        image: AssetImage(
                                          'assets/images/brand/Nike.png',
                                        ),
                                        color:
                                            dark
                                                ? ExColors.white
                                                : ExColors.dark,
                                      ),
                                    ),
                                  ),
                                  // Text-------
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Apple',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.apply(
                                                color:
                                                    dark
                                                        ? ExColors.white
                                                        : ExColors.dark,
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
                                        Text(
                                          '2004 products',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelLarge!.apply(
                                            color:
                                                dark
                                                    ? ExColors.white
                                                    : ExColors.dark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ),
                    ],
                  ),
                ),
                bottom: ExTabBar(
                  tabs: [
                    Tab(child: Text('Sports')),
                    Tab(child: Text('Furniture')),
                    Tab(child: Text('Electronics')),
                    Tab(child: Text('Clothes')),
                    Tab(child: Text('Cosmetics')),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(ExSizes.defaultSpace),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ExSizes.sm),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              ExSizes.cardRadiusLg,
                            ),
                            color: Colors.transparent,
                            border: Border.all(color: ExColors.borderPrimary),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  // Icon---------
                                  Flexible(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      padding: EdgeInsets.all(ExSizes.sm),
                                      decoration: BoxDecoration(
                                        color:
                                            dark
                                                ? ExColors.black
                                                : ExColors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Image(
                                        image: AssetImage(
                                          'assets/images/brand/Nike.png',
                                        ),
                                        color:
                                            dark
                                                ? ExColors.white
                                                : ExColors.dark,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  // Text-------
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Apple',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.apply(
                                                color:
                                                    dark
                                                        ? ExColors.white
                                                        : ExColors.dark,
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
                                        Text(
                                          '2004 products',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelLarge!.apply(
                                            color:
                                                dark
                                                    ? ExColors.white
                                                    : ExColors.dark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        ExSectionHeading(
                          title: 'You might like',
                          onPressed: () {},
                          textColor: dark ? ExColors.white : ExColors.dark,
                        ),
                        const SizedBox(height: 20),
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
                          itemBuilder:
                              (context, index) => ExProductCardVertical(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(ExSizes.defaultSpace),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ExSizes.sm),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              ExSizes.cardRadiusLg,
                            ),
                            color: Colors.transparent,
                            border: Border.all(color: ExColors.borderPrimary),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  // Icon---------
                                  Flexible(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      padding: EdgeInsets.all(ExSizes.sm),
                                      decoration: BoxDecoration(
                                        color:
                                            dark
                                                ? ExColors.black
                                                : ExColors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Image(
                                        image: AssetImage(
                                          'assets/images/brand/Nike.png',
                                        ),
                                        color:
                                            dark
                                                ? ExColors.white
                                                : ExColors.dark,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  // Text-------
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Apple',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.apply(
                                                color:
                                                    dark
                                                        ? ExColors.white
                                                        : ExColors.dark,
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
                                        Text(
                                          '2004 products',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelLarge!.apply(
                                            color:
                                                dark
                                                    ? ExColors.white
                                                    : ExColors.dark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        ExSectionHeading(
                          title: 'You might like',
                          onPressed: () {},
                          textColor: dark ? ExColors.white : ExColors.dark,
                        ),
                        const SizedBox(height: 20),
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
                          itemBuilder:
                              (context, index) => ExProductCardVertical(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(ExSizes.defaultSpace),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ExSizes.sm),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              ExSizes.cardRadiusLg,
                            ),
                            color: Colors.transparent,
                            border: Border.all(color: ExColors.borderPrimary),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  // Icon---------
                                  Flexible(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      padding: EdgeInsets.all(ExSizes.sm),
                                      decoration: BoxDecoration(
                                        color:
                                            dark
                                                ? ExColors.black
                                                : ExColors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Image(
                                        image: AssetImage(
                                          'assets/images/brand/Nike.png',
                                        ),
                                        color:
                                            dark
                                                ? ExColors.white
                                                : ExColors.dark,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  // Text-------
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Apple',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.apply(
                                                color:
                                                    dark
                                                        ? ExColors.white
                                                        : ExColors.dark,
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
                                        Text(
                                          '2004 products',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelLarge!.apply(
                                            color:
                                                dark
                                                    ? ExColors.white
                                                    : ExColors.dark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        ExSectionHeading(
                          title: 'You might like',
                          onPressed: () {},
                          textColor: dark ? ExColors.white : ExColors.dark,
                        ),
                        const SizedBox(height: 20),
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
                          itemBuilder:
                              (context, index) => ExProductCardVertical(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(ExSizes.defaultSpace),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ExSizes.sm),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              ExSizes.cardRadiusLg,
                            ),
                            color: Colors.transparent,
                            border: Border.all(color: ExColors.borderPrimary),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  // Icon---------
                                  Flexible(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      padding: EdgeInsets.all(ExSizes.sm),
                                      decoration: BoxDecoration(
                                        color:
                                            dark
                                                ? ExColors.black
                                                : ExColors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Image(
                                        image: AssetImage(
                                          'assets/images/brand/Nike.png',
                                        ),
                                        color:
                                            dark
                                                ? ExColors.white
                                                : ExColors.dark,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  // Text-------
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Apple',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.apply(
                                                color:
                                                    dark
                                                        ? ExColors.white
                                                        : ExColors.dark,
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
                                        Text(
                                          '2004 products',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelLarge!.apply(
                                            color:
                                                dark
                                                    ? ExColors.white
                                                    : ExColors.dark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        ExSectionHeading(
                          title: 'You might like',
                          onPressed: () {},
                          textColor: dark ? ExColors.white : ExColors.dark,
                        ),
                        const SizedBox(height: 20),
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
                          itemBuilder:
                              (context, index) => ExProductCardVertical(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(ExSizes.defaultSpace),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ExSizes.sm),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              ExSizes.cardRadiusLg,
                            ),
                            color: Colors.transparent,
                            border: Border.all(color: ExColors.borderPrimary),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  // Icon---------
                                  Flexible(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      padding: EdgeInsets.all(ExSizes.sm),
                                      decoration: BoxDecoration(
                                        color:
                                            dark
                                                ? ExColors.black
                                                : ExColors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Image(
                                        image: AssetImage(
                                          'assets/images/brand/Nike.png',
                                        ),
                                        color:
                                            dark
                                                ? ExColors.white
                                                : ExColors.dark,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.0),
                                  // Text-------
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Apple',
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyLarge!.apply(
                                                color:
                                                    dark
                                                        ? ExColors.white
                                                        : ExColors.dark,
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
                                        Text(
                                          '2004 products',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelLarge!.apply(
                                            color:
                                                dark
                                                    ? ExColors.white
                                                    : ExColors.dark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 100,
                                        margin: EdgeInsets.only(
                                          right: ExSizes.sm,
                                        ),
                                        padding: EdgeInsets.all(ExSizes.md),
                                        decoration: BoxDecoration(
                                          color:
                                              dark
                                                  ? ExColors.black
                                                  : ExColors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image(
                                          fit: BoxFit.contain,
                                          image: AssetImage(
                                            'assets/images/brand/Nike.png',
                                          ),
                                          color:
                                              dark
                                                  ? ExColors.white
                                                  : ExColors.dark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        ExSectionHeading(
                          title: 'You might like',
                          onPressed: () {},
                          textColor: dark ? ExColors.white : ExColors.dark,
                        ),
                        const SizedBox(height: 20),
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
                          itemBuilder:
                              (context, index) => ExProductCardVertical(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
