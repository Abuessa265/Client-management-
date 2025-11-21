import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_details_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
 
import '/networks/endpoints.dart';

final class GetMeetingDetailsClientApi {
  static final GetMeetingDetailsClientApi _singleton =
      GetMeetingDetailsClientApi._internal();
  GetMeetingDetailsClientApi._internal();
  static GetMeetingDetailsClientApi get instance => _singleton;

  Future<MeetingDetailsModel> getMeetingDetailsClient(
      String meetingId, String customerId) async {
    try {
      Response response = await getHttp(Endpoints.detailsMeetingClient(
          meetingId: meetingId, customerId: customerId));

      if (response.statusCode == 200) {
        final data =
            MeetingDetailsModel.fromRawJson(json.encode(response.data));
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
