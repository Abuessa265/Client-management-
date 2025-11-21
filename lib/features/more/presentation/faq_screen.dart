import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  List<bool> isExpandedList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        onCall: () {
          NavigationService.goBack();
        },
        title: 'FAQ',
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
          child: StreamBuilder(
            stream: getFaqListRXObj.dataFetcher,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColor.c5F57FF,
                  ),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}'),
                );
              }

              if (!snapshot.hasData || snapshot.data == null) {
                return Center(
                  child: Text('No data available'),
                );
              }

              final faqList = snapshot.data?.data;

              if (faqList == null || faqList.isEmpty) {
                return Center(
                  child: Text('No FAQ data available'),
                );
              }

              // Initialize expanded list if empty or size mismatch
              if (isExpandedList.length != faqList.length) {
                isExpandedList = List.generate(faqList.length, (_) => false);
              }

              return ListView.builder(
                itemCount: faqList.length,
                itemBuilder: (context, index) {
                  var faqData = faqList[index];
                  return Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 25.w),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColor.cF9F9F9,
                        border: Border.all(color: AppColor.cE3E3E3),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    faqData.question.toString(),
                                    // style: TextFontStyle.textStyle16PoppinsW500,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      isExpandedList[index] =
                                          !isExpandedList[index];
                                    });
                                  },
                                  child: SvgPicture.asset(
                                    isExpandedList[index]
                                        ? AppIcons.minus
                                        : AppIcons.pluse,
                                    height: 24.h,
                                    width: 24.w,
                                  ),
                                ),
                              ],
                            ),
                            if (isExpandedList[index]) ...[
                              UIHelper.verticalSpace(10.h),
                              Text(
                                faqData.answer.toString(),
                                style: TextFontStyle.textStyle16PoppinsW500,
                              ),
                            ]
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
