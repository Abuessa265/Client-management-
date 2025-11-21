// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_voice_note_create/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../../../networks/rx_base.dart';

final class ClientVoiceNoteCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = clientVoiceNoteCreateApi.instance;

  ClientVoiceNoteCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> clientVoiceNoteCreate({
    required String customer_id,
    required String title,
    required File? voice_file,
    required String description,
    required int duration,
    required String date,
  }) async {
    try {
      final data = await api.clientVoiceNoteCreate(
          Customer_id: customer_id,
          Title: title,
          Voice_file: voice_file,
          Description: description,
          Duration: duration,
          Date: date);

      // ToastUtil.showShortToast("Create voice note successfully");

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
