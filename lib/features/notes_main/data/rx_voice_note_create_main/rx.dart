// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_voice_note_create_main/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../../networks/rx_base.dart';

final class VoiceNoteCreateMainRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = voiceNoteCreateMainApi.instance;

  VoiceNoteCreateMainRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> voiceNoteCreateMain({
    required String title,
    required File? voice_file,
    required String description,
    required int duration,
    required String date,
  }) async {
    try {
      final data = await api.voiceNoteCreateMain(
          Title: title,
          Voice_file: voice_file,
          Description: description,
          Duration: duration,
          Date: date);

      // ToastUtil.showShortToast("Create voice note main successfully");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      ToastUtil.showShortToast(
          "The file.0 field must not be greater than 5120 kilobytes");
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        errorMessage = error.response!.data['message'];
      } else if (error.response!.data['code'] == 403) {
        errorMessage = error.response!.data['message'];
      } else {
        errorMessage = error.response!.data['message'];
      }
    }
    // log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
