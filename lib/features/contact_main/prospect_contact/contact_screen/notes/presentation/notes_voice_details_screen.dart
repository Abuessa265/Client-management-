// // ignore_for_file: non_constant_identifier_names, unnecessary_null_comparison, use_build_context_synchronously

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
// import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
// import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// class NotesVoiceDetailsScreen extends StatefulWidget {
//   const NotesVoiceDetailsScreen({
//     super.key,
//   });

//   @override
//   State<NotesVoiceDetailsScreen> createState() =>
//       _NotesVoiceDetailsScreenState();
// }

// class _NotesVoiceDetailsScreenState extends State<NotesVoiceDetailsScreen> {
//   final customerId = getGetCustomerContactDetailsListRXObj
//       .dataFetcher.value.data!.customer!.id;

//   final voiceFile =
//       GetVoiceDetailsProspectRXObj.dataFetcher.value.data!.voiceFile;

//   final FlutterSoundPlayer _player = FlutterSoundPlayer();
//   bool _isPlaying = false;

//   @override
//   void initState() {
//     super.initState();
//     _player.openPlayer();
//   }

//   @override
//   void dispose() {
//     _player.closePlayer();
//     super.dispose();
//   }

//   Future<void> _togglePlayback() async {
//     if (voiceFile == null) return;

//     if (_isPlaying) {
//       await _player.stopPlayer();
//     } else {
//       await _player.startPlayer(
//         fromURI: voiceFile,
//         whenFinished: () {
//           setState(() => _isPlaying = false);
//         },
//       );
//     }
//     setState(() => _isPlaying = !_isPlaying);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.c5F57FF,
//       appBar: CustomAppBar(
//         onCall: () {
//           NavigationService.goBack;
//         },
//         title: 'Voice Details',
//       ),
//       body: SizedBox.expand(
//         child: Container(
//           decoration: BoxDecoration(
//             color: AppColor.cFFFFFF,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(40.r),
//               topRight: Radius.circular(40.r),
//             ),
//           ),
//           child: StreamBuilder(
//               stream: GetVoiceDetailsProspectRXObj.dataFetcher,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(
//                     child: CircularProgressIndicator(
//                       color: AppColor.c5F57FF,
//                     ),
//                   );
//                 }

//                 // Show error if there is one
//                 if (snapshot.hasError) {
//                   return Center(
//                     child: Text('Error: ${snapshot.error}'),
//                   );
//                 }

//                 // Check if data is null
//                 if (!snapshot.hasData || snapshot.data == null) {
//                   return Center(
//                     child: Text('No data available'),
//                   );
//                 }

//                 final voiceData = snapshot.data?.data;

//                 return Padding(
//                   padding:
//                       EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Text(
//                               voiceData!.title!,
//                               style: TextFontStyle.textStyle16PoppinsW500
//                                   .copyWith(fontSize: 14.sp),
//                               maxLines: 2,
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(10.w),
//                           Text(
//                             DateTimeUtils.toUiDate(voiceData.date ?? "No date"),
//                             style: TextFontStyle.textStyle10PoppinsW400
//                                 .copyWith(color: AppColor.c848585),
//                           ),
//                         ],
//                       ),
//                       UIHelper.verticalSpace(24.h),
//                       Text(
//                         'Description',
//                         style: TextFontStyle.textStyle16PoppinsW500
//                             .copyWith(fontSize: 14.sp),
//                       ),
//                       UIHelper.verticalSpace(5.h),
//                       Text(
//                         voiceData.description!,
//                         style: TextFontStyle.textStyle10PoppinsW400
//                             .copyWith(color: AppColor.c848585),
//                       ),
//                       // Text("Customer Id:$customerId"),
//                       // Text("Duration : ${widget.duration.toString()}"),
//                       // Text("Meeting Id : ${widget.voiceId.toString()}"),
//                       // Text("File  : ${widget.voiceFile.toString()}"),

//                       if (voiceData.voiceFile != null)
//                         Center(
//                           child: Padding(
//                             padding: EdgeInsets.only(top: 20.h),
//                             child: Column(
//                               children: [
//                                 IconButton(
//                                   icon: Icon(
//                                     _isPlaying
//                                         ? Icons.pause_circle_filled
//                                         : Icons.play_circle_fill,
//                                     color: AppColor.c5F57FF,
//                                     size: 60.r,
//                                   ),
//                                   onPressed: _togglePlayback,
//                                 ),
//                                 Text(
//                                   _isPlaying ? 'Playing...' : 'Play Voice',
//                                   style: TextFontStyle
//                                       .headline24cFFFFFFpoppinsw600
//                                       .copyWith(
//                                     color: AppColor.c5F57FF,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       Spacer(),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: CustomSaveButton(
//                               btnText: 'Delete',
//                               btnColor: AppColor.cE52F1D,
//                               onCall: () async {
//                                 if (customerId != null &&
//                                     voiceData.id != null) {
//                                   showDialog(
//                                     context: context,
//                                     barrierDismissible: false,
//                                     builder: (context) =>
//                                         loadingIndicatorCircle(
//                                             context: context),
//                                   );
//                                   await getNoteVoiceDeleteRxObj
//                                       .notesVoiceDelete(
//                                           voiceData.id!, customerId!);
//                                   Navigator.of(context, rootNavigator: true)
//                                       .pop();

//                                   await getGetNotesListListRXObj
//                                       .getNotesList(customerId!);
//                                   NavigationService.goBack();
//                                 }
//                               },
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(10.w),
//                           Expanded(
//                             child: CustomSaveButton(
//                               btnText: 'Edit',
//                               btnColor: AppColor.c5F57FF,
//                               onCall: () async {
//                                 NavigationService.navigateToWithArgs(
//                                     Routes.editVoiceNoteScreen, {
//                                   'voiceId': voiceData.id.toString(),
//                                   'voiceTitle': voiceData.title,
//                                   'voiceDate': voiceData.date.toString(),
//                                   'voiceDesc': voiceData.description,
//                                 });
//                               },
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 );
//               }),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: non_constant_identifier_names, unnecessary_null_comparison, use_build_context_synchronously

// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:provider/provider.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
// import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
// import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
// import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
// import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
// import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
// import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
// import 'package:thibaudbdx_flutter/networks/api_acess.dart';

// /// =======================
// /// Audio Player Model
// /// =======================
// class AudioPlayerModel extends ChangeNotifier {
//   bool _isPlaying = false;
//   double _currentProgress = 0.0; // 0.0 to 1.0
//   late final List<double> _waveformData;
//   Timer? _playbackTimer;

//   bool get isPlaying => _isPlaying;
//   double get currentProgress => _currentProgress;
//   List<double> get waveformData => _waveformData;

//   AudioPlayerModel() {
//     _waveformData = _generateWaveformData();
//   }

//   List<double> _generateWaveformData() {
//     final Random random = Random();
//     const int numberOfPeaks = 80;
//     final List<double> data = <double>[];
//     for (int i = 0; i < numberOfPeaks; i++) {
//       double value = random.nextDouble();
//       if (i % 7 < 3) {
//         value = 0.5 + random.nextDouble() * 0.5;
//       } else {
//         value = 0.2 + random.nextDouble() * 0.5;
//       }
//       data.add(value.clamp(0.2, 1.0));
//     }
//     return data;
//   }

//   void togglePlayPause() {
//     _isPlaying = !_isPlaying;
//     if (_isPlaying) {
//       _startPlaybackSimulation();
//     } else {
//       _stopPlaybackSimulation();
//     }
//     notifyListeners();
//   }

//   void _startPlaybackSimulation() {
//     _playbackTimer?.cancel();
//     _playbackTimer =
//         Timer.periodic(const Duration(milliseconds: 50), (Timer timer) {
//       if (_currentProgress < 1.0) {
//         _currentProgress += 0.005;
//         if (_currentProgress > 1.0) {
//           _currentProgress = 1.0;
//         }
//         notifyListeners();
//       } else {
//         _stopPlaybackSimulation();
//         _isPlaying = false;
//         _currentProgress = 0.0;
//         notifyListeners();
//       }
//     });
//   }

//   void _stopPlaybackSimulation() {
//     _playbackTimer?.cancel();
//     _playbackTimer = null;
//   }

//   @override
//   void dispose() {
//     _stopPlaybackSimulation();
//     super.dispose();
//   }
// }

// /// Waveform Painter
// /// =======================
// class WaveformDisplay extends StatelessWidget {
//   final List<double> waveformPeaks;
//   final double progress;

//   const WaveformDisplay({
//     super.key,
//     required this.waveformPeaks,
//     required this.progress,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 80,
//       width: double.infinity,
//       child: CustomPaint(
//         painter: WaveformPainter(
//           waveformPeaks: waveformPeaks,
//           progress: progress,
//           activeColor: AppColor.c5F57FF,
//           inactiveColor: AppColor.c5F57FF.withOpacity(0.2),
//         ),
//       ),
//     );
//   }
// }

// class WaveformPainter extends CustomPainter {
//   final List<double> waveformPeaks;
//   final double progress;
//   final Color activeColor;
//   final Color inactiveColor;

//   WaveformPainter({
//     required this.waveformPeaks,
//     required this.progress,
//     required this.activeColor,
//     required this.inactiveColor,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     if (waveformPeaks.isEmpty) return;

//     final double barWidth = size.width / waveformPeaks.length;
//     final double maxBarHeight = size.height;

//     final Paint activePaint = Paint()
//       ..color = activeColor
//       ..strokeWidth = barWidth * 0.7
//       ..strokeCap = StrokeCap.round;

//     final Paint inactivePaint = Paint()
//       ..color = inactiveColor
//       ..strokeWidth = barWidth * 0.7
//       ..strokeCap = StrokeCap.round;

//     final int activeBars = (waveformPeaks.length * progress).floor();

//     for (int i = 0; i < waveformPeaks.length; i++) {
//       final double height = waveformPeaks[i] * maxBarHeight;
//       final double xCenter = i * barWidth + barWidth / 2;

//       if (i < activeBars) {
//         canvas.drawLine(
//           Offset(xCenter, (maxBarHeight - height) / 2),
//           Offset(xCenter, (maxBarHeight + height) / 2),
//           activePaint,
//         );
//       } else {
//         canvas.drawLine(
//           Offset(xCenter, (maxBarHeight - height) / 2),
//           Offset(xCenter, (maxBarHeight + height) / 2),
//           inactivePaint,
//         );
//       }
//     }
//   }

//   @override
//   bool shouldRepaint(covariant WaveformPainter oldDelegate) {
//     return oldDelegate.progress != progress ||
//         oldDelegate.waveformPeaks != waveformPeaks ||
//         oldDelegate.activeColor != activeColor ||
//         oldDelegate.inactiveColor != inactiveColor;
//   }
// }

// /// =======================
// /// NotesVoiceDetailsScreen
// /// =======================
// class NotesVoiceDetailsScreen extends StatefulWidget {
//   const NotesVoiceDetailsScreen({super.key});

//   @override
//   State<NotesVoiceDetailsScreen> createState() =>
//       _NotesVoiceDetailsScreenState();
// }

// class _NotesVoiceDetailsScreenState extends State<NotesVoiceDetailsScreen> {
//   final customerId = getGetCustomerContactDetailsListRXObj
//       .dataFetcher.value.data!.customer!.id;

//   final voiceFile =
//       GetVoiceDetailsProspectRXObj.dataFetcher.value.data!.voiceFile;

//   final FlutterSoundPlayer _player = FlutterSoundPlayer();

//   @override
//   void initState() {
//     super.initState();
//     _player.openPlayer();
//   }

//   @override
//   void dispose() {
//     _player.closePlayer();
//     super.dispose();
//   }

//   Future<void> _togglePlayback(AudioPlayerModel model) async {
//     if (voiceFile == null) return;

//     if (model.isPlaying) {
//       await _player.stopPlayer();
//     } else {
//       await _player.startPlayer(
//         fromURI: voiceFile,
//         whenFinished: () {
//           model.togglePlayPause();
//         },
//       );
//     }
//     model.togglePlayPause();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => AudioPlayerModel(),
//       child: Scaffold(
//         backgroundColor: AppColor.c5F57FF,
//         appBar: CustomAppBar(
//           onCall: () {
//             NavigationService.goBack;
//           },
//           title: 'Voice Details',
//         ),
//         body: SizedBox.expand(
//           child: Container(
//             decoration: BoxDecoration(
//               color: AppColor.cFFFFFF,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(40.r),
//                 topRight: Radius.circular(40.r),
//               ),
//             ),
//             child: StreamBuilder(
//               stream: GetVoiceDetailsProspectRXObj.dataFetcher,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(
//                     child: CircularProgressIndicator(
//                       color: AppColor.c5F57FF,
//                     ),
//                   );
//                 }

//                 if (snapshot.hasError) {
//                   return Center(child: Text('Error: ${snapshot.error}'));
//                 }

//                 if (!snapshot.hasData || snapshot.data == null) {
//                   return const Center(child: Text('No data available'));
//                 }

//                 final voiceData = snapshot.data?.data;
//                 final audioPlayer = Provider.of<AudioPlayerModel>(context);

//                 return Padding(
//                   padding:
//                       EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Text(
//                               voiceData!.title!,
//                               style: TextFontStyle.textStyle16PoppinsW500
//                                   .copyWith(fontSize: 14.sp),
//                               maxLines: 2,
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(10.w),
//                           Text(
//                             DateTimeUtils.toUiDate(voiceData.date ?? "No date"),
//                             style: TextFontStyle.textStyle10PoppinsW400
//                                 .copyWith(color: AppColor.c848585),
//                           ),
//                         ],
//                       ),
//                       UIHelper.verticalSpace(24.h),
//                       Text(
//                         'Description',
//                         style: TextFontStyle.textStyle16PoppinsW500
//                             .copyWith(fontSize: 14.sp),
//                       ),
//                       UIHelper.verticalSpace(5.h),
//                       Text(
//                         voiceData.description!,
//                         style: TextFontStyle.textStyle10PoppinsW400
//                             .copyWith(color: AppColor.c848585),
//                       ),
//                       if (voiceData.voiceFile != null)
//                         Center(
//                           child: Padding(
//                             padding: EdgeInsets.only(top: 20.h),
//                             child: Column(
//                               children: [
//                                 WaveformDisplay(
//                                   waveformPeaks: audioPlayer.waveformData,
//                                   progress: audioPlayer.currentProgress,
//                                 ),
//                                 UIHelper.verticalSpace(20.h),
//                                 IconButton(
//                                   icon: Icon(
//                                     audioPlayer.isPlaying
//                                         ? Icons.pause_circle_filled
//                                         : Icons.play_circle_fill,
//                                     color: AppColor.c5F57FF,
//                                     size: 60.r,
//                                   ),
//                                   onPressed: () => _togglePlayback(audioPlayer),
//                                 ),
//                                 Text(
//                                   audioPlayer.isPlaying
//                                       ? 'Playing...'
//                                       : 'Play Voice',
//                                   style: TextFontStyle
//                                       .headline24cFFFFFFpoppinsw600
//                                       .copyWith(color: AppColor.c5F57FF),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       const Spacer(),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: CustomSaveButton(
//                               btnText: 'Delete',
//                               btnColor: AppColor.cE52F1D,
//                               onCall: () async {
//                                 if (customerId != null &&
//                                     voiceData.id != null) {
//                                   showDialog(
//                                     context: context,
//                                     barrierDismissible: false,
//                                     builder: (context) =>
//                                         loadingIndicatorCircle(
//                                             context: context),
//                                   );
//                                   await getNoteVoiceDeleteRxObj
//                                       .notesVoiceDelete(
//                                           voiceData.id!, customerId!);
//                                   Navigator.of(context, rootNavigator: true)
//                                       .pop();

//                                   await getGetNotesListListRXObj
//                                       .getNotesList(customerId!);
//                                   NavigationService.goBack();
//                                 }
//                               },
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(10.w),
//                           Expanded(
//                             child: CustomSaveButton(
//                               btnText: 'Edit',
//                               btnColor: AppColor.c5F57FF,
//                               onCall: () async {
//                                 NavigationService.navigateToWithArgs(
//                                     Routes.editVoiceNoteScreen, {
//                                   'voiceId': voiceData.id.toString(),
//                                   'voiceTitle': voiceData.title,
//                                   'voiceDate': voiceData.date.toString(),
//                                   'voiceDesc': voiceData.description,
//                                 });
//                               },
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/utils.dart';
import 'package:provider/provider.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_app_bar.dart';
import 'package:thibaudbdx_flutter/common_widgets/custom_save_button.dart';
import 'package:thibaudbdx_flutter/common_widgets/date_time_formate_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/helpers/loding_indicator_widgets.dart';
import 'package:thibaudbdx_flutter/helpers/navigation_service.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

/// =======================
/// Audio Player Model
/// =======================
class AudioPlayerModel extends ChangeNotifier {
  bool _isPlaying = false;
  double _currentProgress = 0.0;
  List<double> _waveformData = [];
  Timer? _waveTimer;

  bool get isPlaying => _isPlaying;
  double get currentProgress => _currentProgress;
  List<double> get waveformData => _waveformData;

  AudioPlayerModel() {
    _waveformData = _generateWaveformData();
  }

  void togglePlayPause() {
    _isPlaying = !_isPlaying;
    if (_isPlaying) {
      _startWaveAnimation();
    } else {
      _stopWaveAnimation();
    }
    notifyListeners();
  }

  List<double> _generateWaveformData() {
    final Random random = Random();
    return List.generate(80, (index) {
      if (index % 7 < 3) return 0.5 + random.nextDouble() * 0.5;
      return 0.2 + random.nextDouble() * 0.5;
    }).map((e) => e.clamp(0.2, 1.0)).toList();
  }

  void _startWaveAnimation() {
    _waveTimer?.cancel();
    _waveTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      _waveformData = _generateWaveformData();
      notifyListeners();
    });
  }

  void _stopWaveAnimation() {
    _waveTimer?.cancel();
    _waveTimer = null;
    _currentProgress = 0.0;
    notifyListeners();
  }

  void updateProgress(double progress) {
    _currentProgress = progress;
    notifyListeners();
  }

  @override
  void dispose() {
    _waveTimer?.cancel();
    super.dispose();
  }
}

/// =======================
/// Waveform Painter
/// =======================
class WaveformDisplay extends StatelessWidget {
  final List<double> waveformPeaks;
  final double progress;

  const WaveformDisplay({
    super.key,
    required this.waveformPeaks,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: double.infinity,
      child: CustomPaint(
        painter: WaveformPainter(
          waveformPeaks: waveformPeaks,
          progress: progress,
          activeColor: AppColor.c5F57FF,
          inactiveColor: AppColor.c5F57FF.withOpacity(0.2),
        ),
      ),
    );
  }
}

class WaveformPainter extends CustomPainter {
  final List<double> waveformPeaks;
  final double progress;
  final Color activeColor;
  final Color inactiveColor;

  WaveformPainter({
    required this.waveformPeaks,
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (waveformPeaks.isEmpty) return;

    final double barWidth = size.width / waveformPeaks.length;
    final double maxBarHeight = size.height;

    final Paint activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = barWidth * 0.7
      ..strokeCap = StrokeCap.round;

    final Paint inactivePaint = Paint()
      ..color = inactiveColor
      ..strokeWidth = barWidth * 0.7
      ..strokeCap = StrokeCap.round;

    final int activeBars = (waveformPeaks.length * progress).floor();

    for (int i = 0; i < waveformPeaks.length; i++) {
      final double height = waveformPeaks[i] * maxBarHeight;
      final double xCenter = i * barWidth + barWidth / 2;

      canvas.drawLine(
        Offset(xCenter, (maxBarHeight - height) / 2),
        Offset(xCenter, (maxBarHeight + height) / 2),
        i < activeBars ? activePaint : inactivePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.waveformPeaks != waveformPeaks;
  }
}

/// =======================
/// NotesVoiceDetailsScreen
/// =======================
class NotesVoiceDetailsScreen extends StatefulWidget {
  const NotesVoiceDetailsScreen({super.key});

  @override
  State<NotesVoiceDetailsScreen> createState() =>
      _NotesVoiceDetailsScreenState();
}

class _NotesVoiceDetailsScreenState extends State<NotesVoiceDetailsScreen> {
  final customerId = getGetCustomerContactDetailsListRXObj
      .dataFetcher.value.data!.customer!.id;

  final voiceFile =
      GetVoiceDetailsProspectRXObj.dataFetcher.value.data!.voiceFile;

  final FlutterSoundPlayer _player = FlutterSoundPlayer();

  @override
  void initState() {
    super.initState();
    _player.openPlayer();
  }

  @override
  void dispose() {
    _player.closePlayer();
    super.dispose();
  }

  Future<void> _togglePlayback(AudioPlayerModel model) async {
    if (voiceFile == null) return;

    if (model.isPlaying) {
      await _player.stopPlayer();
      model.togglePlayPause();
    } else {
      await _player.startPlayer(
        fromURI: voiceFile,
        whenFinished: () {
          model.togglePlayPause();
        },
      );
      model.togglePlayPause();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AudioPlayerModel(),
      child: Scaffold(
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
            child: StreamBuilder(
              stream: GetVoiceDetailsProspectRXObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: AppColor.c5F57FF,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (!snapshot.hasData || snapshot.data == null) {
                  return Center(child: Text('No data available'.tr));
                }

                final voiceData = snapshot.data?.data;
                final audioPlayer = Provider.of<AudioPlayerModel>(context);

                return Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              voiceData!.title!,
                              style: TextFontStyle.textStyle16PoppinsW500
                                  .copyWith(fontSize: 14.sp),
                              maxLines: 2,
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Text(
                            DateTimeUtils.toUiDate(voiceData.date ?? "No date"),
                            style: TextFontStyle.textStyle10PoppinsW400
                                .copyWith(color: AppColor.c848585),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(24.h),
                      Text(
                        'Description'.tr,
                        style: TextFontStyle.textStyle16PoppinsW500
                            .copyWith(fontSize: 14.sp),
                      ),
                      UIHelper.verticalSpace(5.h),
                      Text(
                        voiceData.description!,
                        style: TextFontStyle.textStyle10PoppinsW400
                            .copyWith(color: AppColor.c848585),
                      ),
                      if (voiceData.voiceFile != null)
                        Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 20.h),
                            child: Column(
                              children: [
                                WaveformDisplay(
                                  waveformPeaks: audioPlayer.waveformData,
                                  progress: audioPlayer.isPlaying
                                      ? 1.0
                                      : 0.0, // full animation when playing
                                ),
                                UIHelper.verticalSpace(20.h),
                                IconButton(
                                  icon: Icon(
                                    audioPlayer.isPlaying
                                        ? Icons.pause_circle_filled
                                        : Icons.play_circle_fill,
                                    color: AppColor.c5F57FF,
                                    size: 60.r,
                                  ),
                                  onPressed: () => _togglePlayback(audioPlayer),
                                ),
                                Text(
                                  audioPlayer.isPlaying
                                      ? 'Playing...'.tr
                                      : 'Play Voice'.tr,
                                  style: TextFontStyle
                                      .headline24cFFFFFFpoppinsw600
                                      .copyWith(color: AppColor.c5F57FF),
                                ),
                              ],
                            ),
                          ),
                        ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: CustomSaveButton(
                              btnText: 'Delete'.tr,
                              btnColor: AppColor.cE52F1D,
                              onCall: () async {
                                if (customerId != null &&
                                    voiceData.id != null) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) =>
                                        loadingIndicatorCircle(
                                            context: context),
                                  );
                                  await getNoteVoiceDeleteRxObj
                                      .notesVoiceDelete(
                                          voiceData.id!, customerId!);
                                  Navigator.of(context, rootNavigator: true)
                                      .pop();

                                  await getGetNotesListListRXObj
                                      .getNotesList(customerId!);
                                  NavigationService.goBack();
                                }
                              },
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Expanded(
                            child: CustomSaveButton(
                              btnText: 'Edit'.tr,
                              btnColor: AppColor.c5F57FF,
                              onCall: () async {
                                NavigationService.navigateToWithArgs(
                                    Routes.editVoiceNoteScreen, {
                                  'voiceId': voiceData.id.toString(),
                                  'voiceTitle': voiceData.title,
                                  'voiceDate': voiceData.date.toString(),
                                  'voiceDesc': voiceData.description,
                                });
                              },
                            ),
                          ),
                        ],
                      )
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
