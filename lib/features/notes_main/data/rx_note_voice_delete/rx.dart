import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_note_voice_delete/api.dart';

import '../../../../../../../../networks/rx_base.dart';

final class NoteVoiceMainDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = NotesVoiceDeleteMainApi.instance;

  NoteVoiceMainDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getNotesVoiceData => dataFetcher.stream;

  Future<bool> notesVoiceDelete(int voiceIdMain) async {
    try {
      final data = await api.notesVoiceMainDelete(voiceIdMain = voiceIdMain);
      // log('Data is here : $data');

      // ToastUtil.showShortToast('Main voice deleted successfully');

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
