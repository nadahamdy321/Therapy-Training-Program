import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_messenger/core/constants/extensions.dart';

import '../../../core/constants/color_manager.dart';

class PackageDetailsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const PackageDetailsItem({super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18.sp,
          color: ColorManager.yellowColor,
        ),
        12.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: context.bodySmall
                  .size(12)
                  .w400
                  .colorExt(ColorManager.greyColor),
            ),
            4.verticalSpace,
            Text(
              value,
              style: context.bodyMedium
                  .size(14)
                  .w500
                  .colorExt(ColorManager.blackColor),
            ),
          ],
        ),
      ],
    );
  }
}
