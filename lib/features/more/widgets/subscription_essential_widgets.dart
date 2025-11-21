import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_subscription_button.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/text_tik_icon.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class SubscriptionEssentialWidgets extends StatefulWidget {
  final String pack;
  final String? text;
  const SubscriptionEssentialWidgets(
      {super.key, required this.pack, this.text});

  @override
  State<SubscriptionEssentialWidgets> createState() =>
      _SubscriptionEssentialWidgetsState();
}

class _SubscriptionEssentialWidgetsState
    extends State<SubscriptionEssentialWidgets> {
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
                'Essential',
                style: TextFontStyle.textStyle24PoppinsW700
                    .copyWith(color: AppColor.c000000),
              ),
              UIHelper.verticalSpace(10.h),
              Text(
                widget.pack,
                style: TextFontStyle.textStyle24PoppinsW700
                    .copyWith(color: AppColor.c000000),
              ),
              UIHelper.verticalSpace(10.h),
              Text(
                'VAT/USER/MONTH',
                style: TextFontStyle.textStyle24PoppinsW700
                    .copyWith(color: AppColor.c000000, fontSize: 12.sp),
              ),
              UIHelper.verticalSpace(20.h),
              if (widget.text != null)
                Text(
                  widget.text!,
                  style: TextFontStyle.textStyle10PoppinsW400
                      .copyWith(color: AppColor.c000000),
                  textAlign: TextAlign.center,
                ),
              UIHelper.verticalSpace(30.h),
              Text(
                'Everything in Starter +',
                style: TextFontStyle.textStyle24PoppinsW700
                    .copyWith(color: AppColor.c000000, fontSize: 12.sp),
                textAlign: TextAlign.start,
              ),
              UIHelper.verticalSpace(10.h),
              TextTikIcon(
                text: 'Contact Import Unlimited',
              ),
              TextTikIcon(
                text: 'Business-card scanning',
              ),
              TextTikIcon(
                text: 'Customer/prospect geolocation',
              ),
              TextTikIcon(
                text: 'Import client history (csv)',
              ),
              TextTikIcon(
                text: 'PDF datasheet generation',
              ),
              TextTikIcon(
                text: 'Priority email support',
              ),
              UIHelper.verticalSpace(20.h),
              CustomSubscriptionButton(
                btnText: '   Book a demo',
              )
            ],
          ),
        ),
      ),
    );
  }
}
