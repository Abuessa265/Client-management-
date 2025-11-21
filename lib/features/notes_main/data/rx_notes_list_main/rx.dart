// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_notes_list_main/api.dart';
import 'package:thibaudbdx_flutter/features/notes_main/model/notes_list_main_model.dart';

import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetNotesListMainRX extends RxResponseInt<NoteListMainModel> {
  final api = NotesListMainApi.instance;

  GetNotesListMainRX({required super.empty, required super.dataFetcher});

  ValueStream get allNotesListMainStream => dataFetcher.stream;

  Future<bool> getNotesMainList() async {
    try {
      NoteListMainModel data = await api.getNotesListMain();
      handleSuccessWithReturn(data);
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
