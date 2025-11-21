import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_note_voice_delete/api.dart';

import '../../../../../../../../../networks/rx_base.dart';

final class ClientNoteVoiceDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = ClientNotesVoiceDeleteApi.instance;

  ClientNoteVoiceDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getNotesVoiceData => dataFetcher.stream;

  Future<bool> clientNotesVoiceDelete(int noteVoiceId, int customerId) async {
    try {
      final data = await api.clientNotesVoiceDelete(
          noteVoiceId = noteVoiceId, customerId = customerId);
      log('Data is here : $data');

      // ToastUtil.showShortToast('Task voice deleted successfully');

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
