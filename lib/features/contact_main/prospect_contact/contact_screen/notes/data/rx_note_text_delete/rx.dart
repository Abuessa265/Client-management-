import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_note_text_delete/api.dart';

import '../../../../../../../../../networks/rx_base.dart';

final class NoteTextDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = NotesTextDeleteApi.instance;

  NoteTextDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getNotesTextData => dataFetcher.stream;

  Future<bool> notesTextDelete(int noteTextId, int customerId) async {
    try {
      final data = await api.notesTextDelete(
          noteTextId = noteTextId, customerId = customerId);
      log('Data is here : $data');

      // ToastUtil.showShortToast('Task note deleted successfully');

      handleSuccessWithReturn(data as Map);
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
