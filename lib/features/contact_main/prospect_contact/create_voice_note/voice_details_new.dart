import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class VoiceDetailsNew extends StatefulWidget {
  final String voiceName;
  final String voiceDesc;
  final String voiceDate;
  final String voiceFile;
  const VoiceDetailsNew(
      {super.key,
      required this.voiceName,
      required this.voiceDesc,
      required this.voiceDate,
      required this.voiceFile});

  @override
  State<VoiceDetailsNew> createState() => _VoiceDetailsNewState();
}

class _VoiceDetailsNewState extends State<VoiceDetailsNew> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack;
        },
        title: 'Voice Details'.tr,
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40.r),
              topRight: Radius.circular(40.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.voiceName,
                  style: TextFontStyle.textStyle16PoppinsW500
                      .copyWith(fontSize: 14.sp),
                ),
                UIHelper.verticalSpace(5.h),
                Text(
                  widget.voiceDate,
                  style: TextFontStyle.textStyle10PoppinsW400
                      .copyWith(color: AppColor.c848585),
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  'Description'.tr,
                  style: TextFontStyle.textStyle16PoppinsW500
                      .copyWith(fontSize: 14.sp),
                ),
                UIHelper.verticalSpace(5.h),
                Text(
                  widget.voiceDesc,
                  style: TextFontStyle.textStyle10PoppinsW400
                      .copyWith(color: AppColor.c848585),
                ),
                Spacer(),
                CustomSaveButton(
                  btnText: 'Delete'.tr,
                  onCall: () {},
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
