// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_edit_voice_note/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class VoiceNoteEditClientRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = VoiceNoteEditClientApi.instance;

  VoiceNoteEditClientRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> voiceNoteEditClient({
    required String voiceId,
    required String customer_id,
    required String title,
    required String description,
    required String date,
  }) async {
    try {
      final data = await api.voiceNoteEditClient(
        voiceId: voiceId,
        customer_id: customer_id,
        title: title,
        description: description,
        date: date,
      );

      // log('Success is here : $data');

      // ToastUtil.showShortToast("Edit Voice note successful Client");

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
