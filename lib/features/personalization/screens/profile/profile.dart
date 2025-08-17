import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/texts/section_heading.dart';
import 'package:exapp/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ExAppBar(
        showBackArrow: true,
        title: Text('Profile', style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ExSizes.defaultSpace),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: ExColors.primary,
                        border: Border(),
                      ),
                      child: Center(
                        child: Image(
                          image: AssetImage("assets/images/girl-profile.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Change Profile Picture',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.apply(color: ExColors.primary),
                      ),
                    ),
                  ],
                ),
              ),
              //   Detail
              const SizedBox(height: ExSizes.defaultSpace / 2),
              const Divider(),
              SizedBox(height: ExSizes.spaceBtwItems),
              const ExSectionHeading(
                title: 'Profile Information',
                showActionButton: false,
              ),
              SizedBox(height: ExSizes.spaceBtwItems),
              ProfileMenu(title: 'Name', value: 'Admin@IT', onPressed: () {}),
              ProfileMenu(
                title: 'Username',
                value: 'Admin@IT-009',
                onPressed: () {},
              ),
              const SizedBox(height: ExSizes.defaultSpace / 2),
              const Divider(),
              SizedBox(height: ExSizes.spaceBtwItems),
              const ExSectionHeading(
                title: 'Personal Information',
                showActionButton: false,
              ),
              SizedBox(height: ExSizes.spaceBtwItems),
              ProfileMenu(
                title: 'UserID',
                value: '0009',
                onPressed: () {},
                icon: Iconsax.copy,
              ),
              ProfileMenu(
                title: 'E-mail',
                value: 'adminit@gmail.com',
                onPressed: () {},
              ),
              ProfileMenu(
                title: 'Phone Number',
                value: '+885-97-46-999-83',
                onPressed: () {},
              ),
              ProfileMenu(title: 'Sex', value: 'Male', onPressed: () {}),
              ProfileMenu(
                title: 'Date of Birth',
                value: '16 Oct 2002',
                onPressed: () {},
              ),
              SizedBox(height: ExSizes.spaceBtwItems),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Delete Account',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.apply(color: ExColors.error),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
