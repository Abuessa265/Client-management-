// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_edit_voice_note/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class VoiceNoteMainEditRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = voiceNoteMainEditApi.instance;

  VoiceNoteMainEditRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> voiceNoteMainEdit({
    required String id,
    required String title,
    required String description,
    required String date,
  }) async {
    try {
      final data = await api.voiceNoteMainEdit(
        id: id,
        title: title,
        description: description,
        date: date,
      );

      // ToastUtil.showShortToast("Edit Voice note successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      handleErrorWithReturn(error);
      return false;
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
