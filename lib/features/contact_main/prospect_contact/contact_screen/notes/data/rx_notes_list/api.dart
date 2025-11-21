import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/notes_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class NotesListApi {
  static final NotesListApi _singleton = NotesListApi._internal();
  NotesListApi._internal();
  static NotesListApi get instance => _singleton;

  Future<NotesListModel> getNotesList(int customerId) async {
    try {
      Response response = await getHttp(Endpoints.NotesList(customerId));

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
