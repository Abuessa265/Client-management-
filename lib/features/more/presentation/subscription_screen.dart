import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/subscription_essential_widgets.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/subscription_free_widgets.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/subscription_pro_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen>
    with TickerProviderStateMixin {
  String? _paymentType = "Annual payment";
  bool annualPayment = true;
  bool monthlyPayment = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Subscription',
        onCall: () {
          NavigationService.goBack;
        },
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40.r),
                topRight: Radius.circular(40.r)),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    'WineCRM',
                    style: TextFontStyle.textStyle20PoppinsW600
                        .copyWith(color: AppColor.c010F45),
                  ),
                  UIHelper.verticalSpace(10.h),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 26.w),
                      child: Text(
                        'simplicity for winemakers',
                        style: TextFontStyle.headline14c848585poppinsw400
                            .copyWith(color: AppColor.c010F45),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(40.h),
                  Row(
                    children: [
                      Radio<String>(
                        value: "Annual payment",
                        groupValue: _paymentType,
                        activeColor: AppColor.c5F57FF,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        onChanged: (String? value) {
                          setState(() {
                            _paymentType = value;
                            annualPayment = true;
                            monthlyPayment = false;
                          });
                        },
                      ),
                      UIHelper.horizontalSpace(8.w),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _paymentType = "Annual payment";
                            annualPayment = true;
                            monthlyPayment = false;
                          });
                        },
                        child: Text(
                          "Annual payment",
                          style: TextFontStyle.headline14c484848poppinsw400
                              .copyWith(fontSize: 16.sp),
                        ),
                      )
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),
                  Row(
                    children: [
                      Radio<String>(
                        value: "Monthly payment",
                        groupValue: _paymentType,
                        activeColor: AppColor.c5F57FF,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        onChanged: (String? value) {
                          setState(() {
                            _paymentType = value;
                            annualPayment = false;
                            monthlyPayment = true;
                          });
                        },
                      ),
                      UIHelper.horizontalSpace(8.w),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _paymentType = "Monthly payment";
                            annualPayment = false;
                            monthlyPayment = true;
                          });
                        },
                        child: Text(
                          "Monthly payment",
                          style: TextFontStyle.headline14c848585poppinsw400
                              .copyWith(fontSize: 16.sp),
                        ),
                      )
                    ],
                  ),
                  UIHelper.verticalSpace(20.h),
                  if (annualPayment)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 320.w,
                            child: SubscriptionFreeWidgets(
                              text:
                                  'Manage up to 20 contacts, scheduletasks and tastings, and store documents—all for free.',
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          SizedBox(
                            width: 300.w,
                            child: SubscriptionEssentialWidgets(
                              pack: '€24.90',
                              text: 'TOTAL  €299 excl. tax /user /year',
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          SizedBox(
                            width: 300.w,
                            child: SubscriptionProWidgets(
                              pack: '€49.90',
                              text: 'TOTAL  €599 excl. tax /user /year',
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (monthlyPayment)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 320.w,
                            child: SubscriptionFreeWidgets(
                              text:
                                  'Manage up to 20 contacts, scheduletasks and tastings, and store documents—all for free.',
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          SizedBox(
                            width: 300.w,
                            child: SubscriptionEssentialWidgets(
                              pack: '€29.90',
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          SizedBox(
                            width: 300.w,
                            child: SubscriptionProWidgets(
                              pack: '€59.90',
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
