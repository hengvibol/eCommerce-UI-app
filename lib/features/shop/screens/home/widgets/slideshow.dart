import 'package:exapp/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:exapp/features/shop/controllers/home_controller.dart';
import 'package:get/get.dart';
import '../../../../../common/widgets/container/indicator_container.dart';
import '../../../../../common/widgets/images/rounded_image.dart';

class SlideShow extends StatelessWidget {
  const SlideShow({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged:
                (index, reason) => controller.updatePageIndicator(index),
          ),
          items: [
            ExRoundedImage(imageUrl: 'assets/images/banner1.png'),
            ExRoundedImage(imageUrl: 'assets/images/banner2.jpg'),
            ExRoundedImage(imageUrl: 'assets/images/banner3.jpg'),
          ],
        ),
        SizedBox(height: 12),
        Center(
          child: Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 3; i++)
                  ExIndicatorContainer(
                    width: 20,
                    height: 5,
                    margin: EdgeInsets.only(right: 10),
                    backgroundColor:
                        controller.carouselCurrentIndex.value == i
                            ? Colors.green
                            : ExColors.grey,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
