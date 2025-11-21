// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_edit_text_note/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class TextNoteEditMainRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = textNoteEditMainApi.instance;

  TextNoteEditMainRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> textNoteEditMain({
    required String id,
    required String name,
    required String description,
    required String date,
  }) async {
    try {
      final data = await api.textNoteEditMain(
        id: id,
        name: name,
        description: description,
        date: date,
      );

      // log('Success is here : $data');

      // ToastUtil.showShortToast("Edit Text note successful");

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
