// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_edit_text_note/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class TextNoteEditRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = textNoteEditApi.instance;

  TextNoteEditRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> textNoteEdit({
    required String textId,
    required String customer_id,
    required String name,
    required String description,
    required String date,
  }) async {
    try {
      final data = await api.textNoteEdit(
        textId: textId,
        customer_id: customer_id,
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
