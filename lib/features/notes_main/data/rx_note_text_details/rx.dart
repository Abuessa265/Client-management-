// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/note_text_model.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_note_text_details/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetNoteTextDetailsMainRX extends RxResponseInt<NoteTextModel> {
  final api = GetNoteTextDetailsMainApi.instance;

  GetNoteTextDetailsMainRX({required super.empty, required super.dataFetcher});

  ValueStream get allMTextDetailsStream => dataFetcher.stream;

  Future<bool> getNoteTextDetails(String id) async {
    try {
      NoteTextModel data = await api.getNoteTextDetailsMain(id);
      handleSuccessWithReturn(data);

      // ToastUtil.showShortToast("Text Details show successful");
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
