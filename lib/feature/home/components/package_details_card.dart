import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_messenger/core/constants/extensions.dart';

import '../../../core/constants/color_manager.dart';
import '../../../core/constants/string_manager.dart';
import '../widgets/package_details_item.dart';

class PackageDetailsCard extends StatelessWidget {
  const PackageDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.paddingAll(16),
      decoration: BoxDecoration(
        color: ColorManager.cardColor,
        borderRadius: BorderRadius.circular(16),

      ),
      child: Column(
        children: [
          const PackageDetailsItem(
            icon: Icons.swap_horiz,
            label: StringManager.starEndDate,
            value: StringManager.startEndDateValue,
          ),
        18.verticalSpace,
           const PackageDetailsItem(
            icon: Icons.swap_horiz,
            label: StringManager.acadamy,
            value: StringManager.aceAcademy,
          ),
          18.verticalSpace,

          const PackageDetailsItem(
            icon: Icons.swap_horiz,
            label: StringManager.packageExpiry,
            value: StringManager.packageExpiryValue,
          ),
        ],
      ),
    );
  }
}
