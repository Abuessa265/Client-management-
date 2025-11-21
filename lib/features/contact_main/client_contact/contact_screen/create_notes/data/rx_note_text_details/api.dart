import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/note_text_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';

import '/networks/endpoints.dart';

final class GetNoteTextDetailsClientApi {
  static final GetNoteTextDetailsClientApi _singleton =
      GetNoteTextDetailsClientApi._internal();
  GetNoteTextDetailsClientApi._internal();
  static GetNoteTextDetailsClientApi get instance => _singleton;

  Future<NoteTextModel> getNoteTextDetailsClient(
      String textId, String customerId) async {
    try {
      Response response = await getHttp(Endpoints.detailsTextNoteClient(
          textId: textId, customerId: customerId));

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
