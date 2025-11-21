import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_note_text_delete/api.dart';

import '../../../../../../../../networks/rx_base.dart';

final class NoteTextMainDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = NotesTextMainDeleteApi.instance;

  NoteTextMainDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getNotesTextData => dataFetcher.stream;

  Future<bool> notesTextMainDelete(int noteTextId) async {
    try {
      final data = await api.notesTextMainDelete(noteTextId = noteTextId);
      // log('Data is here : $data');

      // ToastUtil.showShortToast('Task note main deleted successfully');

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
