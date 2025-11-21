import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_subscription_button.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/text_tik_icon.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class SubscriptionFreeWidgets extends StatefulWidget {
  final String? text;

  const SubscriptionFreeWidgets({super.key, this.text});

  @override
  State<SubscriptionFreeWidgets> createState() =>
      _SubscriptionFreeWidgetsState();
}

class _SubscriptionFreeWidgetsState extends State<SubscriptionFreeWidgets> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        //width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: AppColor.primary_color.withValues(alpha: 0.1)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.h),
          child: Column(
            children: [
              Text(
                'Starter',
                style: TextFontStyle.textStyle24PoppinsW700
                    .copyWith(color: AppColor.c000000),
              ),
              UIHelper.verticalSpace(10.h),
              Text(
                'FREE',
                style: TextFontStyle.textStyle24PoppinsW700
                    .copyWith(color: AppColor.c000000, fontSize: 32.sp),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(30.h),
              Text(
                widget.text!,
                style: TextFontStyle.textStyle14PoppinsW400
                    .copyWith(color: AppColor.c000000),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(30.h),
              TextTikIcon(
                text:
                    'Contact import (Manual, CSV, Phone contacts) Max 20 entries',
              ),
              TextTikIcon(
                text: 'Scheduling meetings and tastings',
              ),
              TextTikIcon(
                text: 'Task creation',
              ),
              TextTikIcon(
                text: 'Custom tags',
              ),
              TextTikIcon(
                text: 'Notes (text & voice)',
              ),
              TextTikIcon(
                text: 'Document library',
              ),
              TextTikIcon(
                text: 'Product creation',
              ),
              TextTikIcon(
                text: 'Customer history',
              ),
              TextTikIcon(
                text: 'Mobile & Web Application',
              ),
              UIHelper.verticalSpace(20.h),
              CustomSubscriptionButton(
                btnText: '    Start for free',
                onCall: () {},
              )
            ],
          ),
        ),
      ),
    );
  }
}
