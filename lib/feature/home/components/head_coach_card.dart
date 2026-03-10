import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_messenger/core/constants/asset_manager.dart';
import 'package:whatsapp_messenger/core/constants/extensions.dart';

import '../../../core/constants/color_manager.dart';
import '../../../core/constants/string_manager.dart';

class HeadCoachCard extends StatelessWidget {
  const HeadCoachCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.paddingAll(12),
      decoration: BoxDecoration(
        color: ColorManager.cardColor,
        borderRadius: BorderRadius.circular(16),

      ),
      child: Row(
        children: [
          Image.asset(AssetsManager.imageIcon),

          12.horizontalSpace,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  StringManager.headCoach,
                  style: context.bodySmall
                      .size(12).w400
                      .colorExt(ColorManager.greyColor),
                ),

                4.verticalSpace,

                Text(
                  StringManager.ahmedName,
                  style: context.bodyMedium
                      .size(14)
                      .w600
                      .colorExt(ColorManager.blackColor),
                ),
              ],
            ),
          ),

          Container(
            padding: context.paddingAll(10),
            decoration: BoxDecoration(color: ColorManager.whiteColor,borderRadius: BorderRadius.circular(20)),
            child: Icon(
              Icons.arrow_forward_ios,
              size: 16.sp,
              color: ColorManager.blackColor,
            ),
          )

        ],
      ),
    );
  }

  }

