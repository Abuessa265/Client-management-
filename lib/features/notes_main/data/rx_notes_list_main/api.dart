import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/notes_main/model/notes_list_main_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class NotesListMainApi {
  static final NotesListMainApi _singleton = NotesListMainApi._internal();
  NotesListMainApi._internal();
  static NotesListMainApi get instance => _singleton;

  Future<NoteListMainModel> getNotesListMain() async {
    try {
      Response response = await getHttp(Endpoints.noteListMain());

      if (response.statusCode == 200) {
        final data = NoteListMainModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
