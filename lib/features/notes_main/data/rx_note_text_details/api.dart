import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/note_text_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';

import '/networks/endpoints.dart';

final class GetNoteTextDetailsMainApi {
  static final GetNoteTextDetailsMainApi _singleton =
      GetNoteTextDetailsMainApi._internal();
  GetNoteTextDetailsMainApi._internal();
  static GetNoteTextDetailsMainApi get instance => _singleton;

  Future<NoteTextModel> getNoteTextDetailsMain(String id) async {
    try {
      Response response = await getHttp(Endpoints.userNotesText(id));

      if (response.statusCode == 200) {
        final data = NoteTextModel.fromRawJson(json.encode(response.data));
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
