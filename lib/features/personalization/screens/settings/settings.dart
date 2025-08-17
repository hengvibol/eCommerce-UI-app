import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/features/personalization/screens/address/add_new_address.dart';
import 'package:exapp/features/personalization/screens/address/address.dart';
import 'package:exapp/features/personalization/screens/profile/profile.dart';
import 'package:exapp/features/personalization/screens/settings/widgets/setting_menu.dart';
import 'package:exapp/features/shop/screens/cart/cart.dart';
import 'package:exapp/features/shop/screens/order/order.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ExAppBar(
              title: Text(
                'Account',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),

            //   profile
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: ExSizes.md),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: dark ? ExColors.primary : ExColors.grey,
                            border: Border(),
                          ),
                          child: Center(
                            child: Image(
                              image: AssetImage(
                                "assets/images/girl-profile.png",
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        title: Text(
                          'Heng Vibol',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        subtitle: Text(
                          'admin@gmail.com',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: IconButton(
                          onPressed: () => Get.to(() => ProfileScreen()),
                          icon: Icon(Iconsax.edit),
                        ),
                      ),
                      SizedBox(height: 20),
                      Divider(
                        indent: 20,
                        endIndent: 20,
                        thickness: 2,
                        color: dark ? ExColors.primary : ExColors.grey,
                      ),
                      SizedBox(height: 20),
                      SettingMenu(
                        icon: Icons.dark_mode,
                        title: 'Dark Mode',
                        subTitle: 'Light Mode & Dark Mode',
                        trailing: Switch(value: true, onChanged: (value) {}),
                      ),
                      SettingMenu(
                        icon: Iconsax.safe_home,
                        title: 'My Addresses',
                        subTitle: 'Set shopping delivery address',
                        onTap: () => Get.to(() => UserAddressScreen()),
                      ),
                      SettingMenu(
                        icon: Iconsax.shopping_cart,
                        title: 'My Cart',
                        subTitle: 'Add, remove products and move to checkout',
                        onTap: () => Get.to(() => CartScreen()),
                      ),
                      SettingMenu(
                        icon: Iconsax.bag_tick,
                        title: 'My Order',
                        subTitle: 'In-progress and Completed Orders',
                        onTap: () => Get.to(() => OrderScreen()),
                      ),
                      SettingMenu(
                        icon: Iconsax.bank,
                        title: 'Bank Account',
                        subTitle: 'Withdraw balance to registered bank account',
                      ),
                      SettingMenu(
                        icon: Iconsax.discount_shape,
                        title: 'My Coupons',
                        subTitle: 'List of all the discounted coupons',
                      ),
                      SettingMenu(
                        icon: Iconsax.notification,
                        title: 'Notifications',
                        subTitle: 'Set only kind of notification message',
                      ),
                      SettingMenu(
                        icon: Iconsax.safe_home,
                        title: 'Account Privacy',
                        subTitle: 'Manage data usage and connected',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
