// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_details_meeting/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetMeetingDetailsRX extends RxResponseInt<MeetingDetailsModel> {
  final api = GetMeetingDetailsApi.instance;

  GetMeetingDetailsRX({required super.empty, required super.dataFetcher});

  ValueStream get allMeetingDetailsStream => dataFetcher.stream;

  Future<bool> getAllMeetingDetails(String meetingId, String customerId) async {
    try {
      MeetingDetailsModel data =
          await api.getMeetingDetails(meetingId, customerId);
      handleSuccessWithReturn(data);

      // ToastUtil.showShortToast("Meeting Details show successful");
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
