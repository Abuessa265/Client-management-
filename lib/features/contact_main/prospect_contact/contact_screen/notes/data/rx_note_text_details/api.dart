import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/note_text_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';

import '/networks/endpoints.dart';

final class GetNoteTextDetailsApi {
  static final GetNoteTextDetailsApi _singleton =
      GetNoteTextDetailsApi._internal();
  GetNoteTextDetailsApi._internal();
  static GetNoteTextDetailsApi get instance => _singleton;

  Future<NoteTextModel> getNoteTextDetails(
      String textId, String customerId) async {
    try {
      Response response = await getHttp(Endpoints.detailsTextNoteProspect(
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
