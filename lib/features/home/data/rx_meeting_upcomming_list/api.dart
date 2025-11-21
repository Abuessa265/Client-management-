import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_meeting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class UpcommingMeetingListApi {
  static final UpcommingMeetingListApi _singleton =
      UpcommingMeetingListApi._internal();
  UpcommingMeetingListApi._internal();

  static UpcommingMeetingListApi get instance => _singleton;

  Future<UpcommigMeetingListModel> getUpcommingMeetingList() async {
    try {
      Response response = await getHttp(Endpoints.upcommigMeeting());

      if (response.statusCode == 200) {
        final data =
            UpcommigMeetingListModel.fromRawJson(json.encode(response.data));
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
