import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/voice_note_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class VoiceDetailsProspectApi {
  static final VoiceDetailsProspectApi _singleton =
      VoiceDetailsProspectApi._internal();
  VoiceDetailsProspectApi._internal();
  static VoiceDetailsProspectApi get instance => _singleton;

  Future<VoiceNoteDetailsModel> getVoiceDetailsProspect(
      String voiceId, String customerId) async {
    try {
      Response response = await getHttp(Endpoints.detailsVoiceNoteProspect(
          voiceId: voiceId, customerId: customerId));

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
