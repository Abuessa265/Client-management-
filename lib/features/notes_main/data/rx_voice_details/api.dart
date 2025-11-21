import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/voice_note_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class VoiceDetailsMainApi {
  static final VoiceDetailsMainApi _singleton = VoiceDetailsMainApi._internal();
  VoiceDetailsMainApi._internal();
  static VoiceDetailsMainApi get instance => _singleton;

  Future<VoiceNoteDetailsModel> getVoiceDetailsMain(String id) async {
    try {
      Response response = await getHttp(Endpoints.userNotesVoiceEdit(id));

      if (response.statusCode == 200) {
        final data =
            VoiceNoteDetailsModel.fromRawJson(json.encode(response.data));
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
