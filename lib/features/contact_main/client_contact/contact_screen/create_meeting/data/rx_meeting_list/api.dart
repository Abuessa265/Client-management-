import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetClientMeetingListApi {
  static final GetClientMeetingListApi _singleton =
      GetClientMeetingListApi._internal();
  GetClientMeetingListApi._internal();
  static GetClientMeetingListApi get instance => _singleton;

  Future<MeetingListModel> getAllClientMeetingList(int meetId) async {
    try {
      final data = {
        "meeting_id": meetId,
      };
      Response response =
          await getHttp(Endpoints.clientMeetingList(meetId), data);

      if (response.statusCode == 200) {
        final data = MeetingListModel.fromRawJson(json.encode(response.data));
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
