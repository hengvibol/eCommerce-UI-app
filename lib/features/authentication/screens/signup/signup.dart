import 'package:exapp/features/authentication/controllers/signup/signup_controller.dart';
import 'package:exapp/features/authentication/screens/signup/success.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:exapp/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/image_string.dart';
import 'package:exapp/utils/constants/sizes.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);

    final controller = Get.put(SignupController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 30.0, right: 20.0, left: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //   Title
              Text(
                "Let's create your account.",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 50),
              Column(
                children: [
                  Form(
                    key: controller.signupFormKey,
                    child: Column(
                      children: [
                        // Username
                        TextFormField(
                          controller: controller.username,
                          validator:
                              (value) => ExValidator.validateEmptyText(
                                "Username",
                                value,
                              ),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.user_add),
                            labelText: "Username",
                          ),
                        ),
                        SizedBox(height: 20),
                        // Email
                        TextFormField(
                          controller: controller.email,
                          validator:
                              (value) => ExValidator.validateEmail(value),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.direct),
                            labelText: "Email",
                          ),
                        ),
                        SizedBox(height: 20),
                        // Password
                        TextFormField(
                          controller: controller.password,
                          validator:
                              (value) => ExValidator.validatePassword(value),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.password_check),
                            labelText: "Password",
                            suffixIcon: Icon(Iconsax.eye_slash),
                          ),
                        ),
                        SizedBox(height: 20),
                        // Cf Password
                        TextFormField(
                          controller: controller.confirmPassword,
                          validator:
                              (value) => ExValidator.validateConfirmPassword(
                                value,
                                "Confirm Password",
                              ),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.password_check),
                            labelText: "Confirm Password",
                            suffixIcon: Icon(Iconsax.eye_slash),
                          ),
                        ),

                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Get.to(() => controller.signup()),
                            child: Text("Create Account"),
                          ),
                        ),
                        SizedBox(height: 50),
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
                        SizedBox(height: 20),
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
