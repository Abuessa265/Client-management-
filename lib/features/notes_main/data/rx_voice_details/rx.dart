// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/voice_note_details_model.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_voice_details/api.dart';

import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetVoiceDetailsMainRX extends RxResponseInt<VoiceNoteDetailsModel> {
  final api = VoiceDetailsMainApi.instance;

  GetVoiceDetailsMainRX({required super.empty, required super.dataFetcher});

  ValueStream get allNotesListStream => dataFetcher.stream;

  Future<bool> getVoiceDetailsMain(String id) async {
    try {
      VoiceNoteDetailsModel data = await api.getVoiceDetailsMain(id);
      handleSuccessWithReturn(data);
      // ToastUtil.showShortToast('Voice details show main');
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
