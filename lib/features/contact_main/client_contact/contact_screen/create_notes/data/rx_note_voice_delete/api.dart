import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class ClientNotesVoiceDeleteApi {
  static final ClientNotesVoiceDeleteApi _singleton = ClientNotesVoiceDeleteApi._internal();
  ClientNotesVoiceDeleteApi._internal();
  static ClientNotesVoiceDeleteApi get instance => _singleton;

  Future<bool> clientNotesVoiceDelete(int notesVoiceId, int customerId) async {
    try {
      Response response =
          await deleteHttp(Endpoints.clientNoteVoiceDelete(notesVoiceId, customerId));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        // final data = jsonDecode(jsonEncode(response.data));

        return true;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}

final class MysingletonClass {
  // private constructor.
  MysingletonClass._internal();

  //only one object is created.
  static final MysingletonClass _singleton = MysingletonClass._internal();

  static MysingletonClass get instance => _singleton;
}
