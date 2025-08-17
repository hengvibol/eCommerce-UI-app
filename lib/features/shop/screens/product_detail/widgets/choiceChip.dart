import 'package:exapp/common/widgets/container/circularContainer.dart';
import 'package:exapp/utils/constants/colors.dart';
import 'package:exapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class ExChoiceChip extends StatelessWidget {
  const ExChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = ExHelperFunctions.getColor(text) != null;
    return ChoiceChip(
      label: isColor ? const SizedBox() : Text(text),
      selected: selected,
      onSelected: onSelected,
      labelStyle: TextStyle(color: selected ? ExColors.white : null),
      avatar:
          isColor
              ? ExCircularContainer(
                height: 50,
                width: 50,
                backgroundColor: ExHelperFunctions.getColor(text)!,
              )
              : null,
      shape: isColor ? CircleBorder() : null,
      labelPadding: isColor ? EdgeInsets.all(0) : null,
      padding: isColor ? EdgeInsets.all(0) : null,
      selectedColor: isColor ? Colors.green : null,
      backgroundColor: isColor ? ExHelperFunctions.getColor(text)! : null,
    );
  }
}
