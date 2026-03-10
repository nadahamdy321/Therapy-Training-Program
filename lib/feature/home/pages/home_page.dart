import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_messenger/core/constants/extensions.dart';
import 'package:whatsapp_messenger/core/constants/string_manager.dart';
import 'package:whatsapp_messenger/core/widgets/custom_elevated_button.dart';
import 'package:whatsapp_messenger/feature/home/components/package_details_card.dart';
import 'package:whatsapp_messenger/feature/home/components/total_progress_card.dart';

import '../../../core/constants/color_manager.dart';
import '../components/Program_Info_Row.dart';
import '../components/head_coach_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton.filled(
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: ColorManager.whiteColor,
            shape: CircleBorder(
                side: BorderSide(
                    color: ColorManager.greyColor.withValues(alpha: 0.4))),
          ),
          icon: Padding(
            padding: context.paddingOnly(start: 10),
            child: Icon(
              Icons.arrow_back_ios,
              size: 24.sp,
              color: Colors.black,
            ),
          ),
        ),
        title: Text(
          StringManager.myProgress,
          style: context.bodyMedium
              .colorExt(ColorManager.blackColor)
              .size(16)
              .w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: context.paddingAll(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringManager.therapyTrainingProgram,
                              style: context.bodyMedium
                                  .size(16)
                                  .w600
                                  .colorExt(ColorManager.blackColor),
                            ),
                            Text(
                              StringManager.date,
                              style: context.bodySmall
                                  .size(14)
                                  .w500
                                  .colorExt(ColorManager.greyColor),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: context.paddingSymmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: ColorManager.pinkColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          StringManager.activeProgram,
                          style: context.bodySmall
                              .size(12)
                              .w600
                              .colorExt(ColorManager.yellowColor),
                        ),
                      ),
                    ],
                  ),
                  20.verticalSpace,
                ],
              ),
              const TotalProgressCard(),
              35.verticalSpace,
              const ProgramInfoRow(),
              35.verticalSpace,
              const HeadCoachCard(),
              30.verticalSpace,
              Text(
                StringManager.location,
                style: context.bodyMedium.w600.size(14),
              ),
              20.verticalSpace,
              Container(
                padding: context.paddingAll(12),
                decoration: BoxDecoration(
                  color: ColorManager.cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      StringManager.locationDescription,
                      style: context.bodyMedium.w400.size(12),
                    ),
                    10.verticalSpace,
                    Text(
                      StringManager.viewOnMap,
                      style: context.bodyMedium.w600
                          .size(12)
                          .colorExt(ColorManager.primaryColor),
                    )
                  ],
                ),
              ),
              25.verticalSpace,
              Text(
                StringManager.packageDetails,
                style: context.bodyMedium.w600.size(14),
              ),
              15.verticalSpace,
              const PackageDetailsCard(),
              35.verticalSpace,
              CustomElevatedButton(
                onPressed: () {},
                text: StringManager.viewOnCalender,
              ),
              5.verticalSpace,
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    StringManager.viewReceipt,
                    style: context.bodyMedium
                        .size(14)
                        .w500

                        .colorExt(ColorManager.primaryColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
