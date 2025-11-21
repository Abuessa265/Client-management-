import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetMeetingListApi {
  static final GetMeetingListApi _singleton = GetMeetingListApi._internal();
  GetMeetingListApi._internal();
  static GetMeetingListApi get instance => _singleton;

  Future<MeetingListModel> getAllMeetingList(int meetId) async {

    try {
      final data ={
        "meeting_id": meetId,
      };
      Response response = await getHttp(Endpoints.meetingList(meetId),data);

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
