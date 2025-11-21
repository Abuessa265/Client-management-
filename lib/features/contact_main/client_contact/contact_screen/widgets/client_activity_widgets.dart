import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class ClientActivityWidgets extends StatelessWidget {
  final String icons;
  final String tittle;
  final String date;
  final String time;
  const ClientActivityWidgets(
      {super.key,
      required this.icons,
      required this.tittle,
      required this.date,
      required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      child: Container(
        // height: 56.h,
        decoration: BoxDecoration(color: AppColor.cFFFFFF),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 9.h, horizontal: 12.w),
          child: Row(
            children: [
              Container(
                height: 24.h,
                width: 22.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: AppColor.c5F57FF),
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  // ignore: deprecated_member_use
                  child: SvgPicture.asset(icons, color: AppColor.cFFFFFF),
                ),
              ),
              UIHelper.horizontalSpace(18.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tittle,
                      style: TextFontStyle.textStyle14PoppinsW400,
                      // maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      date,
                      style: TextFontStyle.textStyle10PoppinsW400
                          .copyWith(color: AppColor.c838484),
                    )
                  ],
                ),
              ),
              Spacer(),
              Text(time),
            ],
          ),
        ),
      ),
    );
  }
}
