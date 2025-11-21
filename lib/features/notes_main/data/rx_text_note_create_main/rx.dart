// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_text_note_create_main/api.dart';

import '../../../../../../../../networks/rx_base.dart';

final class TextNoteCreateMainRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = CreateTextNoteMainApi.instance;

  TextNoteCreateMainRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> textNoteMainCreate({
    required String name,
    required String description,
    required String date,
  }) async {
    try {
      final data = await api.textNoteMainCreate(
        name: name,
        description: description,
        date: date,
      );

      log('Success is here : $data');

      // ToastUtil.showShortToast("Create text note main successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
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
