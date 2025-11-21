// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PDFViewerScreen extends StatelessWidget {
  final String pdfUrl;

  const PDFViewerScreen({super.key, required this.pdfUrl});

  Future<void> _downloadPdf(String pdfUrl, BuildContext context) async {
    var status = await Permission.manageExternalStorage.request();
    if (status.isDenied) {
      status = await Permission.storage.request();
    }

    if (status.isGranted) {
      final externalDir = await getExternalStorageDirectory();
      if (externalDir != null) {
        final id = await FlutterDownloader.enqueue(
          url: pdfUrl,
          savedDir: externalDir.path,
          showNotification: true,
          openFileFromNotification: true,
          saveInPublicStorage: true,
        );
      }
    } else if (status.isPermanentlyDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Storage permission is permanently denied'),
          action: SnackBarAction(
            label: 'Open Settings',
            onPressed: () {
              openAppSettings();
            },
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Storage permission denied'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wine PDF Viewer'),
        actions: [
          IconButton(
            onPressed: () => _downloadPdf(pdfUrl, context),
            icon: const Icon(Icons.download),
          ),
        ],
      ),
      body: SfPdfViewer.network(
        pdfUrl,
      ),
    );
  }
}
