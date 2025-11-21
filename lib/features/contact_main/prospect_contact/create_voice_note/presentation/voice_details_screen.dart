import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_fonts.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_images.dart';

class VoiceDetailsScreen extends StatefulWidget {
  final String? filePath;

  const VoiceDetailsScreen({super.key, this.filePath});

  @override
  State<VoiceDetailsScreen> createState() => _VoiceDetailsScreenState();
}

class _VoiceDetailsScreenState extends State<VoiceDetailsScreen> {
  final FlutterSoundPlayer _player = FlutterSoundPlayer();
  String? _currentlyPlayingPath;
  List<FileSystemEntity> audioFiles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await Permission.storage.request();
    await _player.openPlayer();
    await _loadFiles();
  }

  Future<void> _loadFiles() async {
    final dir = await getApplicationDocumentsDirectory();
    final files = dir
        .listSync()
        .where(
            (file) => file.path.endsWith('.aac') || file.path.endsWith('.mp3'))
        .toList();
    setState(() {
      audioFiles = files;
      _isLoading = false;
    });
  }

  Future<void> _playRecording(String path) async {
    if (_currentlyPlayingPath != null) {
      await _player.stopPlayer();
    }

    await _player.startPlayer(
      fromURI: path,
      whenFinished: () {
        setState(() {
          _currentlyPlayingPath = null;
        });
      },
    );
    setState(() {
      _currentlyPlayingPath = path;
    });
  }

  Future<void> _stopPlaying() async {
    await _player.stopPlayer();
    setState(() {
      _currentlyPlayingPath = null;
    });
  }

  bool _isPlaying(String path) => _currentlyPlayingPath == path;

  void _deleteRecording(FileSystemEntity file) async {
    if (await File(file.path).exists()) {
      if (_currentlyPlayingPath == file.path) {
        await _stopPlaying();
      }

      await File(file.path).delete();
      setState(() {
        audioFiles.remove(file);
      });

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Recording deleted')),
      );
    }
  }

  String _getFileSize(File file) {
    final sizeInBytes = file.lengthSync();
    final sizeInKB = (sizeInBytes / 1024).toStringAsFixed(2);
    return "$sizeInKB KB";
  }

  String _getFileDate(File file) {
    final lastModified = file.lastModifiedSync();
    return DateFormat('yyyy-MM-dd – hh:mm a').format(lastModified);
  }

  @override
  void dispose() {
    _player.closePlayer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('Saved Recordings')),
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
          'Voice Details',
          style: TextFontStyle.headline24cFFFFFFpoppinsw600,
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(12),
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : audioFiles.isEmpty
                ? Center(child: Text("No recordings found"))
                : ListView.builder(
                    itemCount: audioFiles.length,
                    itemBuilder: (context, index) {
                      final file = audioFiles[index] as File;
                      final fileName = file.path.split('/').last;
                      final fileSize = _getFileSize(file);
                      final fileDate = _getFileDate(file);
                      final isPlaying = _isPlaying(file.path);

                      return Card(
                        child: ListTile(
                          title: Text(fileName),
                          subtitle: Text("Size: $fileSize\nDate: $fileDate"),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColor.c5F57FF,
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    isPlaying ? Icons.pause : Icons.play_arrow,
                                    color: AppColor.cFFFFFF,
                                  ),
                                  onPressed: () {
                                    isPlaying
                                        ? _stopPlaying()
                                        : _playRecording(file.path);
                                  },
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteRecording(file),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
