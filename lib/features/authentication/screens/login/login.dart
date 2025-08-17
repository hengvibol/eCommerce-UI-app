import 'package:exapp/features/authentication/screens/signup/signup.dart';
import 'package:exapp/navigationMenu.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/image_string.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 56, right: 20, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo Title Subtitle
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(
                    height: 100,
                    image: AssetImage(
                      dark ? ExImages.darkAppLogo : ExImages.lightAppLogo,
                    ),
                  ),
                  Text(
                    "Welcome back,",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    "Discover Limitless Choices and Unmatched \nConvenience.",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Form(
                    child: Column(
                      children: [
                        // Email
                        TextFormField(
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.direct),
                            labelText: "Email",
                          ),
                        ),
                        SizedBox(height: 20),
                        // Password
                        TextFormField(
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.password_check),
                            labelText: "Password",
                            suffixIcon: Icon(Iconsax.eye_slash),
                          ),
                        ),
                        SizedBox(height: 12),
                        //   Remember & Forget Password
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Remember
                            Row(
                              children: [
                                Checkbox(value: true, onChanged: (value) {}),
                                const Text("Remember me"),
                              ],
                            ),

                            // Forget Password
                            TextButton(
                              onPressed: () {},
                              child: const Text("Forget Password!"),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed:
                                () => Get.to(() => const NavigationMenu()),
                            child: Text("Sign In"),
                          ),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => Get.to(() => const SignupScreen()),
                            child: Text("Create account"),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Flexible(
                              child: Divider(
                                color: dark ? Colors.white : ExColors.black,
                                thickness: 0.5,
                                indent: 60,
                                endIndent: 5,
                              ),
                            ),
                            Text(
                              "Or sign in with",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            Flexible(
                              child: Divider(
                                color: dark ? Colors.white : ExColors.black,
                                thickness: 0.5,
                                indent: 5,
                                endIndent: 60,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: ExColors.info),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: const Image(
                                  width: ExSizes.iconMd,
                                  height: ExSizes.iconMd,
                                  image: AssetImage(ExImages.google),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: ExColors.info),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: const Image(
                                  width: ExSizes.iconMd,
                                  height: ExSizes.iconMd,
                                  image: AssetImage(ExImages.facebook),
                                ),
                              ),
                            ),
                          ],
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
