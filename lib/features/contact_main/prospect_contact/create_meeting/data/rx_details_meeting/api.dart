import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetMeetingDetailsApi {
  static final GetMeetingDetailsApi _singleton =
      GetMeetingDetailsApi._internal();
  GetMeetingDetailsApi._internal();
  static GetMeetingDetailsApi get instance => _singleton;

  Future<MeetingDetailsModel> getMeetingDetails(
      String meetingId, String customerId) async {
    try {
      Response response = await getHttp(Endpoints.detailsMeetingProspect(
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
