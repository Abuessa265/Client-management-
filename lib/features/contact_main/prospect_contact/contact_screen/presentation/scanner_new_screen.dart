import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/prospect_contact_details.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ScannerNewScreen extends StatefulWidget {
  const ScannerNewScreen({super.key});

  @override
  State<ScannerNewScreen> createState() => _ScannerNewScreenState();
}

class _ScannerNewScreenState extends State<ScannerNewScreen> {
  File? frontImage;
  File? backImage;
  bool isLoading = false;

  final ImagePicker picker = ImagePicker();

  // 🔹 New list to store all images
  final List<File> imagesList = [];

  // Pick front or back image
  Future<void> pickImage(bool isFront) async {
    // 🔹 Stop if already 2 images selected
    if (imagesList.length >= 2) {
      ToastUtil.showShortToast("Maximum 2 images allowed");
      return;
    }
    final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        maxHeight: 700,
        maxWidth: 700,
        imageQuality: 50);
    if (pickedFile != null) {
      setState(() {
        if (isFront) {
          frontImage = File(pickedFile.path);
          imagesList.add(frontImage!); // add to list
        } else {
          backImage = File(pickedFile.path);
          imagesList.add(backImage!); // add to list
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: CustomAppBar(
        title: 'Scan a Business Card',
        onCall: () async {
          await NavigationService.goBack();
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Front & Back Images
            GestureDetector(
              onTap: () => pickImage(true),
              child: Container(
                height: 200,
                color: Colors.grey[300],
                child: frontImage != null
                    ? Image.file(frontImage!, fit: BoxFit.contain)
                    : const Center(child: Text("Front Side")),
              ),
            ),
            UIHelper.verticalSpace(12.h),
            GestureDetector(
              onTap: () => pickImage(false),
              child: Container(
                height: 200,
                color: Colors.grey[300],
                child: backImage != null
                    ? Image.file(backImage!, fit: BoxFit.contain)
                    : const Center(child: Text("Back Side")),
              ),
            ),

            UIHelper.verticalSpace(60.h),

            CustomSaveButton(
              btnText: 'Scan Card',
              btnColor: AppColor.c5F57FF,
              onCall: () async {
                if (imagesList.isEmpty) {
                  ToastUtil.showShortToast("Please capture at least one image");
                  return;
                }
                var result = await ScanABusinessCardRxObj.scanABusinessCard(
                    imageList: imagesList);

                if (result == true) {
                  final data = ScanABusinessCardRxObj.dataFetcher.value.data;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProspectContactDetails(
                        name: data?.ownerName ?? '',
                        companyName: data?.companyName ?? '',
                        contactType: data?.contactType ?? '',
                        address: data?.address ?? '',
                        city: data?.city ?? '',
                        zipCode: data?.zipCode ?? '',
                        email: data?.email ?? '',
                        website: data?.website ?? '',
                        additionalInfo: data?.description ?? '',
                        phone: data?.phone ?? '',
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
