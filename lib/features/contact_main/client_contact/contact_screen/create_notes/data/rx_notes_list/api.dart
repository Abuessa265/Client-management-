import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/notes_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class ClientNotesListApi {
  static final ClientNotesListApi _singleton = ClientNotesListApi._internal();
  ClientNotesListApi._internal();
  static ClientNotesListApi get instance => _singleton;

  Future<NotesListModel> getClientNotesList(int customerId) async {
    try {
      Response response = await getHttp(Endpoints.ClientNotesList(customerId));

      if (response.statusCode == 200) {
        final data = NotesListModel.fromRawJson(json.encode(response.data));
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
