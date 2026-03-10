import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_messenger/core/constants/extensions.dart';
import 'package:whatsapp_messenger/core/constants/string_manager.dart';

import '../../../core/constants/color_manager.dart';


class ProgramInfoRow extends StatelessWidget {
  const ProgramInfoRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.whiteColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                StringManager.capacity,
                  style: context.bodySmall
                      .size(12).w400
                      .colorExt(ColorManager.greyColor),
                ),
                3.verticalSpace,
                Text(
                  "10 - 30",
                  style: context.bodyMedium
                      .size(14)
                      .w600
                      .colorExt(ColorManager.blackColor),
                ),
              ],
            ),
          ),

          Container(
            height: 40.h,
            width: 1,
            color: ColorManager.greyColor.withValues(alpha: 0.3),
          ),

          Expanded(
            child: Column(
              children: [
                Text(
                StringManager.level,
                  style: context.bodySmall
                      .size(12).w400
                      .colorExt(ColorManager.greyColor),
                ),
                3.verticalSpace,

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.keyboard_arrow_up,
                      size: 25.sp,
                      color: ColorManager.primaryColor,
                    ),
                    Text(
                        StringManager.beginner,
                      style: context.bodyMedium
                          .size(14)
                          .w600
                          .colorExt(ColorManager.blackColor),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            height: 40.h,
            width: 1,
            color: ColorManager.greyColor.withValues(alpha: 0.3),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                StringManager.field,
                  style: context.bodySmall
                      .size(12).w400
                      .colorExt(ColorManager.greyColor),
                ),
                3.verticalSpace,

                Text(
                  StringManager.therapy,
                  style: context.bodyMedium
                      .size(14)
                      .w600
                      .colorExt(ColorManager.blackColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );

  }
}
