import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:get/get.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class UpdateTagProspectScreen extends StatefulWidget {
  final int id;
  final String name;
  final String color;
  const UpdateTagProspectScreen(
      {super.key, required this.id, required this.name, required this.color});

  @override
  State<UpdateTagProspectScreen> createState() =>
      _UpdateTagProspectScreenState();
}

class _UpdateTagProspectScreenState extends State<UpdateTagProspectScreen> {
  // Color selectedColor = Color(0xFF00ACC1); // Default Restaurant button color
  Color selectedColor = Colors.green[800]!;
  TextEditingController tagNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  // String tagName = 'Restaurant';
  String tagName = '';
  @override
  void initState() {
    super.initState();
    tagName = widget.name; // Set initial tagName
    tagNameController.text = widget.name; // Set initial controller value
  }

  // Top row colors
  final List<Color> topColors = [
    Color(0xFF039BE5),
    Color(0xFF00ACC1),
    Color(0xFF26A69A),
    Color(0xFF8BC34A),
    Color(0xFF4CAF50),
    Color(0xFF00ACC1),
    Color(0xFF054637),
  ];

  // Bottom row colors
  final List<Color> bottomColors = [
    Color(0xFF00897B),
    Color(0xFF43A047),
    Color(0xFFFF5734),
    Color(0xFF7CB342),
    Color(0xFF00BFA5),
    Color(0xFF00897B),
    Color(0xFF0D6E3E),
  ];
  String colorToHex(Color color) =>
      '#${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';

  @override
  void dispose() {
    tagNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Update Tag'.tr,
        onCall: () {
          NavigationService.goBack();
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
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpace(24.h),
                      Text('Tag Details'.tr,
                          style: TextFontStyle.textStyle16PoppinsW500),
                      UIHelper.verticalSpace(16.h),
                      Text('Tag Name'.tr,
                          style: TextFontStyle.textStyle13PoppinsW400),
                      UIHelper.verticalSpace(8.h),
                      SizedBox(
                        height: 50.h,
                        child: TextFormField(
                          controller: tagNameController,
                          onChanged: (value) {
                            setState(() {
                              tagName = value;
                            });
                          },
                          decoration: InputDecoration(
                            fillColor: AppColor.cFFFFFF,
                            hintText: widget.name,
                            isDense: true,
                            border: InputBorder.none,
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                    color: AppColor.c848585
                                        .withValues(alpha: 0.2))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                    color: AppColor.c848585
                                        .withValues(alpha: 0.2))),
                            disabledBorder: InputBorder.none,
                          ),
                        ),
                      ),
                      UIHelper.verticalSpace(24.h),
                      Text('Color'.tr,
                          style: TextFontStyle.textStyle13PoppinsW400),
                      UIHelper.verticalSpace(8.h),
                      SizedBox(
                        height: 50.h,
                        child: TextFormField(
                          readOnly: true,
                          decoration: InputDecoration(
                            fillColor: AppColor.cFFFFFF,
                            hintText: 'Select color'.tr,
                            isDense: true,
                            border: InputBorder.none,
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                    color: AppColor.c848585
                                        .withValues(alpha: 0.2))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                    color: AppColor.c848585
                                        .withValues(alpha: 0.2))),
                            disabledBorder: InputBorder.none,
                            suffixIcon: Padding(
                              padding: EdgeInsets.all(12.h),
                              child: SvgPicture.asset(
                                AppIcons.color,
                              ),
                            ),
                          ),
                        ),
                      ),

                      UIHelper.verticalSpace(24.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: topColors
                            .map((color) => _buildColorCircle(color))
                            .toList(),
                      ),
                      UIHelper.verticalSpace(10.h),
                      // Second row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: bottomColors
                            .map((color) => _buildColorCircle(color))
                            .toList(),
                      ),
                      UIHelper.verticalSpace(40.h),
                      // Restaurant Button
                      GestureDetector(
                        onTap: () {},
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 30),
                            decoration: BoxDecoration(
                              color: selectedColor,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Text(
                              tagName.isEmpty ? 'Restaurant'.tr : tagName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                      UIHelper.verticalSpace(40.h),
                      CustomSaveButton(
                        btnText: 'Update Tag'.tr,
                        onCall: () async {
                          // _submitForm();
                          if (_formKey.currentState!.validate()) {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) =>
                                  loadingIndicatorCircle(context: context),
                            );

                            bool updateTagSuccess =
                                await getUpdateTagApiObj.updateTag(
                                    id: widget.id,
                                    name: tagNameController.text.trim(),
                                    color: colorToHex(selectedColor));

                            // ignore: use_build_context_synchronously
                            Navigator.of(context, rootNavigator: true).pop();

                            if (updateTagSuccess) {
                              ToastUtil.showShortToast(
                                  'Tag update successful'.tr);
                              NavigationService.navigateTo(
                                  Routes.tagsProspectScreen);
                            } else {
                              ToastUtil.showShortToast(
                                  getRegisterRxObj.errorMessage ??
                                      'Update tag create failed'.tr);
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            )),
      ),
    );
  }

  Widget _buildColorCircle(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
        child: CircleAvatar(
          radius: 10,
          backgroundColor: color,
        ),
      ),
    );
  }
}
