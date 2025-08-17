import 'package:exapp/common/widgets/appbar/appbar.dart';
import 'package:exapp/common/widgets/container/rounded_container.dart';
import 'package:exapp/features/shop/screens/order/widgets/order_list.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/constants/sizes.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: ExAppBar(title: Text('My Order'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ExSizes.defaultSpace),
          child: OrderList(),
        ),
      ),
    );
  }
}
