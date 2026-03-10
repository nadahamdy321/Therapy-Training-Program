import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_messenger/core/constants/extensions.dart';

import '../../../core/constants/asset_manager.dart';
import '../../../core/constants/color_manager.dart';
import '../../../core/constants/string_manager.dart';

class TotalProgressCard extends StatelessWidget {
  const TotalProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.paddingAll(12),
      decoration: BoxDecoration(
        color: ColorManager.cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  padding: context.paddingAll(8),
                  decoration: BoxDecoration(
                      color: ColorManager.whiteColor,
                      borderRadius: BorderRadius.circular(25)),
                  child: Image.asset(AssetsManager.doctorIcon)),
              10.horizontalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringManager.totalProgress,
                    style: context.bodyMedium
                        .size(12)
                        .colorExt(ColorManager.greyTextColor),
                  ),
                  Row(
                    children: [
                      Text(
                        "12",
                        style: context.bodyMedium
                            .size(22)
                            .w700
                            .colorExt(ColorManager.blackColor),
                      ),
                      Text(
                        " / 20 Sessions",
                        style: context.bodySmall
                            .size(12)
                            .colorExt(ColorManager.greyTextColor),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
          16.verticalSpace,
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.6,
              minHeight: 8,
              backgroundColor: ColorManager.greyColor.withValues(alpha: 0.3),
              valueColor: const AlwaysStoppedAnimation(
                ColorManager.primaryColor,
              ),
            ),
          ),
          10.verticalSpace,
          Row(
            children: [
              Container(
                width: 8.w,
                height: 8.h,
                decoration: BoxDecoration(
                  color: ColorManager.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
              6.horizontalSpace,
              Text(
                StringManager.completed,
                style: context.bodySmall
                    .size(12)
                    .w400
                    .colorExt(ColorManager.blackColor),
              ),
              20.horizontalSpace,
              Container(
                width: 8.w,
                height: 8.h,
                decoration: BoxDecoration(
                  color: ColorManager.greyColor.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
              ),
              6.horizontalSpace,
              Text(
                StringManager.remaining,
                style: context.bodySmall
                    .size(12)
                    .w400
                    .colorExt(ColorManager.blackColor),
              ),
            ],
          )
        ],
      ),
    );
  }
}
