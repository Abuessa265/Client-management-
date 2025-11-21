// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

// class ScannerScreen extends StatefulWidget {
//   const ScannerScreen({super.key});

//   @override
//   State<ScannerScreen> createState() => _ScannerScreenState();
// }

// class _ScannerScreenState extends State<ScannerScreen> {
//   File? frontImage;
//   File? backImage;
//   bool isLoading = false;
//   Map<String, String> details = {};

//   final ImagePicker picker = ImagePicker();

//   // Pick front or back image
//   Future<void> pickImage(bool isFront) async {
//     final XFile? pickedFile =
//         await picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       setState(() {
//         if (isFront) {
//           frontImage = File(pickedFile.path);
//         } else {
//           backImage = File(pickedFile.path);
//         }
//       });
//     }
//   }

//   // Extract text using ML Kit
//   Future<String> extractText(File imageFile) async {
//     final textRecognizer = TextRecognizer();
//     final inputImage = InputImage.fromFile(imageFile);
//     final RecognizedText recognizedText =
//         await textRecognizer.processImage(inputImage);
//     return recognizedText.text;
//   }

//   // Parse text into fields
//   Map<String, String> parseText(String text) {
//     String name = "";
//     String email = "";
//     String phone = "";
//     String company = "";
//     String jobTitle = "";

//     RegExp emailPattern = RegExp(r'[\w\.-]+@[\w\.-]+\.\w+');
//     RegExp phonePattern = RegExp(r'(\+?\d[\d\s-]{7,})');

//     final emailMatch = emailPattern.firstMatch(text);
//     if (emailMatch != null) email = emailMatch.group(0)!;

//     final phoneMatch = phonePattern.firstMatch(text);
//     if (phoneMatch != null) phone = phoneMatch.group(0)!;

//     List<String> lines = text.split('\n');
//     if (lines.isNotEmpty) {
//       name = lines.first.trim();
//       if (lines.length > 1) jobTitle = lines[1].trim(); // 2nd line = Job Title
//     }

//     for (var line in lines) {
//       if (line.contains("Ltd") ||
//           line.contains("Inc") ||
//           line.toLowerCase().contains("company")) {
//         company = line.trim();
//         break;
//       }
//     }

//     return {
//       "Name": name,
//       "JobTitle": jobTitle,
//       "Email": email,
//       "Phone": phone,
//       "Company": company
//     };
//   }

//   // Scan card
//   Future<void> scanCard({bool scanBothSides = true}) async {
//     if (frontImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please capture the front side image")),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     String frontText = await extractText(frontImage!);
//     String backText = "";

//     if (scanBothSides && backImage != null) {
//       backText = await extractText(backImage!);
//     }

//     String fullText = "$frontText\n$backText";
//     Map<String, String> parsed = parseText(fullText);

//     setState(() {
//       details = parsed;
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cFFFFFF,
//       appBar: CustomAppBar(
//         title: 'Scan a Business Card',
//         onCall: () {
//           NavigationService.goBack;
//         },
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Save button on the top-right
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 CustomSaveButton(
//                   btnText: 'Save',
//                   onCall: () {
//                     // Add your save logic here
//                   },
//                 ),
//               ],
//             ),
//             UIHelper.verticalSpace(10.h),

//             // Front & Back Images
//             Row(
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => pickImage(true),
//                     child: Container(
//                       height: 150,
//                       color: Colors.grey[300],
//                       child: frontImage != null
//                           ? Image.file(frontImage!, fit: BoxFit.cover)
//                           : const Center(child: Text("Front Side")),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => pickImage(false),
//                     child: Container(
//                       height: 150,
//                       color: Colors.grey[300],
//                       child: backImage != null
//                           ? Image.file(backImage!, fit: BoxFit.cover)
//                           : const Center(child: Text("Back Side")),
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // Scan button with choice dialog
//             GestureDetector(
//               onTap: isLoading
//                   ? null
//                   : () async {
//                       // Show dialog to choose front only or both sides
//                       final choice = await showDialog<bool>(
//                         context: context,
//                         builder: (context) => AlertDialog(
//                           title: const Text("Scan Options"),
//                           content: const Text(
//                               "Do you want to scan both front and back sides?"),
//                           actions: [
//                             TextButton(
//                               onPressed: () => Navigator.pop(context, false),
//                               child: const Text("Front Only"),
//                             ),
//                             TextButton(
//                               onPressed: () => Navigator.pop(context, true),
//                               child: const Text("Front & Back"),
//                             ),
//                           ],
//                         ),
//                       );

//                       if (choice != null) {
//                         await scanCard(scanBothSides: choice);
//                       }
//                     },
//               child: Container(
//                 height: 52.h,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10.r),
//                     color: AppColor.c5F57FF),
//                 child: Center(
//                   child: isLoading
//                       ? CircularProgressIndicator(
//                           color: AppColor.cFFFFFF,
//                         )
//                       : Text(
//                           'Scan Card',
//                           textAlign: TextAlign.center,
//                           style: TextFontStyle.textStyle20PoppinsW600.copyWith(
//                             fontSize: 18.sp,
//                             color: AppColor.cFFFFFF,
//                           ),
//                         ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 30),

//             // Show scanned details
//             if (details.isNotEmpty)
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Card Details:',
//                       style: TextFontStyle.textStyle20PoppinsW600),
//                   UIHelper.verticalSpace(10.h),
//                   Text("Name: ${details["Name"]}"),
//                   Text("Job Title: ${details["JobTitle"]}"),
//                   Text("Company: ${details["Company"]}"),
//                   Text("Phone: ${details["Phone"]}"),
//                   Text("Email: ${details["Email"]}"),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
