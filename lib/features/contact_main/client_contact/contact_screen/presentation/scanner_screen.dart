// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_ml_kit/google_ml_kit.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

// class ScannerScreen extends StatefulWidget {
//   const ScannerScreen({super.key});

//   @override
//   State<ScannerScreen> createState() => _ScannerScreenState();
// }

// class _ScannerScreenState extends State<ScannerScreen> {
//   String extractedText = '';

//   Future<void> pickImageAndScanText() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);

//     if (pickedFile == null) return;

//     final inputImage = InputImage.fromFile(File(pickedFile.path));
//     // ignore: deprecated_member_use
//     final textRecognizer = GoogleMlKit.vision.textRecognizer();

//     try {
//       final RecognizedText recognizedText =
//           await textRecognizer.processImage(inputImage);
//       setState(() {
//         extractedText = recognizedText.text;
//       });
//     } catch (e) {
//       setState(() {
//         extractedText = 'Error recognizing text: $e';
//       });
//     } finally {
//       textRecognizer.close();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               UIHelper.verticalSpace(20.h),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Container(
//                   height: 40,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(10),
//                     boxShadow: const [
//                       BoxShadow(
//                         color: Colors.black12,
//                         blurRadius: 5,
//                       ),
//                     ],
//                   ),
//                   child: Center(
//                     child: Text(
//                       "QR Scanner",
//                       style: TextFontStyle.textStyle13PoppinsW400,
//                     ),
//                   ),
//                 ),
//               ),
//               UIHelper.verticalSpace(130.h),
//               Center(
//                 child: GestureDetector(
//                   onTap: pickImageAndScanText,
//                   child: Container(
//                     width: 200.w,
//                     height: 200.h,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300],
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.center_focus_strong,
//                         size: 120,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               UIHelper.verticalSpace(50.h),
//               if (extractedText.isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Text(extractedText,
//                       style: TextFontStyle.textStyle14PoppinsW400),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
