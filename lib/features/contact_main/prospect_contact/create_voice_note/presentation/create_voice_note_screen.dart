import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_cancel_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_voice_note/presentation/voice_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/widget/cusotm_text_form_fild.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/provider/voice_details_provider.dart';

class CreateVoiceNotesScreen extends StatefulWidget {
  const CreateVoiceNotesScreen({super.key});

  @override
  State<CreateVoiceNotesScreen> createState() => _CreateVoiceNotesScreenState();
}

class _CreateVoiceNotesScreenState extends State<CreateVoiceNotesScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _voiceTttle = TextEditingController();
  final TextEditingController _voiceDetails = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        _dateController.text = "${selectedDate.toLocal()}".split(' ')[0];
      });
    }
  }

  String? selectedName;

  // ignore: unused_field
  final bool _value = false;

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;
  String? _filePath;
  Timer? _timer;
  int _elapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    _initRecorder();
  }

  Future<void> _initRecorder() async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
    if (kDebugMode) {
      print(_recorder);
    }
  }

  Future<void> _startRecording() async {
    final dir = await getApplicationDocumentsDirectory();
    _filePath =
        '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.aac';
    await _recorder.startRecorder(toFile: _filePath);
    _startTimer();
    setState(() => _isRecording = true);
  }

  Future<void> _stopRecording() async {
    await _recorder.stopRecorder();
    _stopTimer();
    setState(() => _isRecording = false);
    if (kDebugMode) {
      print('Recording saved at: $_filePath');
    }
  }

  void _startTimer() {
    _elapsedSeconds = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  String? _validateFilePath(String? path) {
    if (path == null || path.isEmpty) {
      return 'Please record a voice note first';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Provider.of<VoiceDetailsProvider>(context, listen: false).addVoiceDetails(
          _voiceTttle.text,
          _voiceDetails.text,
          _filePath!,
          _dateController.text);
      final fileError = _validateFilePath(_filePath);
      if (fileError != null) {
        Get.snackbar("Error", fileError);
        return;
      }
      Future.delayed(Duration(seconds: 2), () {
        // ignore: use_build_context_synchronously
        Navigator.of(context).pop(); // dismiss the dialog
      });

      // Get.to(
      //   VoiceDetailsScreen(
      //     // title: _voiceTttle.text,
      //     //details: _voiceDetails.text,
      //     filePath: _filePath!,
      //   ),
      // );
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "Added successfully",
              style: TextFontStyle.textStyle16cFCF9F5poppinsW400.copyWith(
                color: AppColor.c000000,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _stopTimer();
    _recorder.closeRecorder();
    _voiceTttle.dispose();
    _voiceDetails.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedTime =
        '${(_elapsedSeconds ~/ 60).toString().padLeft(2, '0')}:${(_elapsedSeconds % 60).toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: AppBar(
        toolbarHeight: 150.h,
        backgroundColor: AppColor.c5F57FF,
        leading: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Transform.scale(
              scale: 2,
              child: SvgPicture.asset(AppImages.backbutton),
            ),
          ),
        ),
        title: Text(
          'Voice Note',
          style: TextFontStyle.headline24cFFFFFFpoppinsw600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(24.h),
              Text('Contact',
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _voiceTttle,
                maxLines: 1,
                //readOnly: tru,
                fillColor: AppColor.cFAFAFA,
                hintTxt: ' Knight Tiger',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(24.h),
              Text(
                'Note Details',
                style: TextFontStyle.headline18c3F3B3Bpoppinsw500,
              ),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _voiceDetails,
                maxLines: 3,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Task Description',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter details';
                  }
                  return null;
                },
              ),
              Text('Date', style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                readOnly: true,
                maxLines: 1,
                controller: _dateController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select Date',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter date';
                  }
                  return null;
                },
                suffixIcon: Transform.scale(
                  scale: 0.60,
                  child: GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Image.asset(
                      AppImages.clender,
                      height: 20.h,
                    ),
                  ),
                ),
              ),

              // Voice Recording Section
              UIHelper.verticalSpace(20.h),
              Center(
                child: Text(
                  formattedTime,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Column(
                children: [
                  Center(
                      child: Text(
                          'Tap on Record button to start recording voice')),
                  Center(child: Text('* Maximum duration is 10 Minutes')),
                ],
              ),
              UIHelper.verticalSpace(20.h),

              Center(
                child: GestureDetector(
                  onTap: () {
                    _isRecording ? _stopRecording() : _startRecording();
                  },
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: AppColor.c5F57FF,
                    child: SvgPicture.asset(AppIcons.microphone),
                  ),
                ),
              ),
              UIHelper.verticalSpace(6.h),
              Center(child: Text('Record')),
              UIHelper.verticalSpace(20.h),

              if (_filePath != null)
                Text(
                  'Recording saved',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.green),
                ),

              // ..........voise show screen ............//

              if (_filePath != null)
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      if (kDebugMode) {
                        print(_isRecording);
                      }
                      if (_filePath != null) {
                        Get.to(VoiceDetailsScreen(filePath: _filePath));
                      } else {
                        Get.snackbar(
                          "No Recording",
                          "Please record something first",
                        );
                      }
                    },
                    child: Text('Next Screen'),
                  ),
                ),

              //..........voise show screen ............//

              UIHelper.verticalSpace(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomCancelButton(
                      btnText: 'Cancel',
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: CustomSaveButton(
                      btnText: 'Save',
                      onCall: _submitForm,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
