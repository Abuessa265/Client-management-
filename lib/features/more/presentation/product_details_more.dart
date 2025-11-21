// ignore_for_file: unused_element

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_text_container.dart';
import 'package:thibaudbdx_flutter/features/more/widgets/pdf_viewer.widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';
import 'package:url_launcher/url_launcher.dart';

class ProductDetailsMore extends StatefulWidget {
  const ProductDetailsMore({super.key});

  @override
  State<ProductDetailsMore> createState() => _ProductDetailsMoreState();
}

class _ProductDetailsMoreState extends State<ProductDetailsMore> {
  pw.Widget _buildSectionTitle(String title) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Center(
        child: pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 16,
            //fontWeight: pw.FontWeight.bold,
            color: PdfColors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c5F57FF,
      appBar: CustomAppBar(
        title: 'Product Details',
        onCall: () {
          NavigationService.goBack;
        },
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40.r),
              topLeft: Radius.circular(40.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
            child: StreamBuilder(
              stream: getProductDetailsRxObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(child: Text('No product details found.'));
                }
                final product = snapshot.data!;
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: Image.network(
                          product.data?.image ?? AppImages.imageone,
                          height: 250.h,
                          width: double.infinity,
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              AppImages.imageone,
                              height: 250.h,
                              width: double.infinity,
                              fit: BoxFit.fill,
                            );
                          },
                        ),
                      ),
                      UIHelper.verticalSpace(20.h),
                      Text(
                        'General Information',
                        style: TextFontStyle.headline18c3F3B3Bpoppinsw500,
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.wineName ?? 'Wine name',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.cuvee ?? 'Cuvee',
                      ),
                      UIHelper.verticalSpace(20.h),
                      // CustomTextContainer(
                      // textAdd: product.data?. ?? 'Appellation',
                      // ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.color ?? 'Color',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.soilType ?? 'Soil Type',
                      ),
                      UIHelper.verticalSpace(20.h),
                      // CustomTextContainer(
                      // textAdd: product.data?.grapeVarieties ?? 'Grape varieties',
                      // ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd:
                            product.data?.harvestAgeing ?? 'Harvest and Ageing',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.food ?? 'Food Pairings',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.tastingNotes ?? 'Tasting Notes',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.awards ?? 'Awards',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.companyName ?? 'Company name',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.address ?? 'Address/City',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.phone ?? '+97875874564765',
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomTextContainer(
                        textAdd: product.data?.email ?? 'jkffhfhgh@gmail.com',
                      ),
                      UIHelper.verticalSpace(20.h),
                      GestureDetector(
                        onTap: () async {
                          final urlString =
                              product.data?.website ?? 'www.example.com';
                          final url = Uri.parse(urlString.startsWith('http')
                              ? urlString
                              : 'https://$urlString');

                          if (await canLaunchUrl(url)) {
                            await launchUrl(url,
                                mode: LaunchMode.externalApplication);
                          } else {
                            throw 'Could not launch $url';
                          }
                          //  NavigationService.launchURL(url);
                        },
                        child: CustomTextContainer(
                          textAdd: product.data?.website ??
                              'www.jhjuuijghihjjikuuy.com',
                        ),
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomSaveButton(
                        btnText: 'Generate PDF',
                        onCall: () async {
                          // _generatePDF();
                          bool success = await generateproductpdfRxObj
                              .deleteProduct(product.data!.id!);
                          if (success) {
                            // Navigate to the PDF viewer screen
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PDFViewerScreen(
                                  pdfUrl: generateproductpdfRxObj
                                      .getFileData.value.downloadUrl!,
                                ),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to generate PDF'),
                              ),
                            );
                          }
                        },
                      ),
                      UIHelper.verticalSpace(20.h),
                      CustomCancelButton(
                        btnText: 'Delete',
                        onCall: () async {
                          final result = await deletProductRxObj
                              .deleteProduct(product.data!.id!);

                          if (result) {
                            await getProductRxObj.getAllProductList();
                            NavigationService.goBack;
                          } else {
                            // Handle error if needed
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to delete product.'),
                              ),
                            );
                          }
                        },
                      ),
                      UIHelper.verticalSpace(20.h),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
