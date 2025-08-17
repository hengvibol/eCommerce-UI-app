import 'package:exapp/features/personalization/screens/settings/settings.dart';
import 'package:exapp/features/shop/screens/favorite/favorite_screen.dart';
import 'package:exapp/features/shop/screens/home/home_sreen.dart';
import 'package:exapp/features/shop/screens/store/store_screen.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
        () => ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: NavigationBar(
            height: 80,
            elevation: 0,
            selectedIndex: controller.selectedIndex.value,
            backgroundColor: Colors.transparent,
            indicatorColor:
                dark ? ExColors.white.withOpacity(0.1) : ExColors.grey,
            onDestinationSelected:
                (index) => controller.selectedIndex.value = index,
            destinations: const [
              NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
              NavigationDestination(
                icon: Icon(Iconsax.heart),
                label: 'Favorite',
              ),
              NavigationDestination(
                icon: Icon(Iconsax.personalcard),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
      body: Obx(() => controller.screen[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final screen = [
    const HomeScreen(),
    const StoreScreen(),
    const FavoriteScreen(),
    const SettingsScreen(),
  ];
}
