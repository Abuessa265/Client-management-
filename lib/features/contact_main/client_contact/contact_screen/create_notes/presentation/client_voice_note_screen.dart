// ignore_for_file: unused_element

import 'dart:async';
import 'dart:io';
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
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';
import 'package:thibaudbdx_flutter/provider/voice_details_provider.dart';

class ClientVoiceNoteScreen extends StatefulWidget {
  const ClientVoiceNoteScreen({super.key});

  @override
  State<ClientVoiceNoteScreen> createState() => _ClientVoiceNoteScreenState();
}

class _ClientVoiceNoteScreenState extends State<ClientVoiceNoteScreen> {
  final customerId =
      GetCustomerContactClientDetailsRXObj.dataFetcher.value.data!.customer!.id;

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

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;
  String? _filePath;
  File? _voiceFile;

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
    if (kDebugMode) print(_recorder);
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
    _voiceFile = File(_filePath!);
    setState(() => _isRecording = false);
    if (kDebugMode) print('Recording saved at: $_filePath');
  }

  void _startTimer() {
    _elapsedSeconds = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      setState(() => _elapsedSeconds++);
      if (_elapsedSeconds >= 600 && _isRecording) {
        await _stopRecording();
        Get.snackbar("Info", "Maximum recording time (10 minute) reached");
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  String? _validateFilePath(String? path) {
    if (path == null || path.isEmpty) return 'Please record a voice note first';
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final fileError = _validateFilePath(_filePath);
      if (fileError != null) {
        Get.snackbar("Error", fileError);
        return;
      }

      Provider.of<VoiceDetailsProvider>(context, listen: false).addVoiceDetails(
        _voiceTttle.text,
        _voiceDetails.text,
        _filePath!,
        _dateController.text,
      );

      Get.to(VoiceDetailsScreen(filePath: _filePath!));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Voice details added successfully!")),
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
    int durationInSeconds = _elapsedSeconds;

    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      appBar: AppBar(
        toolbarHeight: 100.h,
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
          'Voice Note'.tr,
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
              Text('Title'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _voiceTttle,
                maxLines: 1,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Title'.tr,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter a title'.tr
                    : null,
              ),
              UIHelper.verticalSpace(24.h),
              Text('Date'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                readOnly: true,
                maxLines: 1,
                controller: _dateController,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Select Date'.tr,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter date' : null,
                suffixIcon: Transform.scale(
                  scale: 0.60,
                  child: GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Image.asset(AppImages.clender, height: 20.h),
                  ),
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Text('Voice Details'.tr,
                  style: TextFontStyle.headline18c3F3B3Bpoppinsw500),
              UIHelper.verticalSpace(8.h),
              CustomTextFormFieldWidget(
                controller: _voiceDetails,
                maxLines: 2,
                fillColor: AppColor.cFAFAFA,
                hintTxt: 'Description'.tr,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter details'.tr
                    : null,
              ),
              UIHelper.verticalSpace(30.h),
              Center(
                child: Text(
                  formattedTime,
                  style: const TextStyle(
                      fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Text(
                'Tap on Record button to start recording voice  * Maximum duration is 10 Minute'
                    .tr,
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(20.h),
              Center(
                child: GestureDetector(
                  onTap: () =>
                      _isRecording ? _stopRecording() : _startRecording(),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: AppColor.c5F57FF,
                    child: SvgPicture.asset(AppIcons.microphone),
                  ),
                ),
              ),
              UIHelper.verticalSpace(6.h),
              Center(child: Text('Record'.tr)),
              UIHelper.verticalSpace(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: CustomCancelButton(btnText: 'Cancel'.tr)),
                  UIHelper.horizontalSpace(10.w),
                  Expanded(
                    child: CustomSaveButton(
                      btnText: 'Save'.tr,
                      onCall: () async {
                        if (customerId != null && _voiceFile != null) {
                          await ClientVoiceNoteCreateRxObj
                              .clientVoiceNoteCreate(
                            customer_id: customerId.toString(),
                            title: _voiceTttle.text.trim(),
                            voice_file: _voiceFile!,
                            description: _voiceDetails.text.trim(),
                            duration: durationInSeconds,
                            date: _dateController.text.trim(),
                          );
                          await GetClientNotesListListRXObj.getClientNotesList(
                              customerId!);
                          NavigationService.goBack();
                        } else {
                          Get.snackbar("Error", "No recording file found".tr);
                        }
                      },
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(40.h)
            ],
          ),
        ),
      ),
    );
  }
}
