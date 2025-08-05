import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';


class DotIndicator extends StatelessWidget {
  const DotIndicator({super.key, this.isActive = false});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ZohSizes.sm,
      width: isActive ? ZohSizes.spaceBtwSections : ZohSizes.spaceBtwZoh,
      decoration: BoxDecoration(
        color: isActive ? ZohColors.primaryColor : Colors.grey,
        borderRadius: BorderRadius.circular(ZohSizes.xs),
      ),
    );
  }
}