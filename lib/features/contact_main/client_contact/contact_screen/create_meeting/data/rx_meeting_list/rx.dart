// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_meeting_list/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_list_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetClientMeetingListRX extends RxResponseInt<MeetingListModel> {
  final api = GetClientMeetingListApi.instance;

  GetClientMeetingListRX({required super.empty, required super.dataFetcher});

  ValueStream get allClientMeetingListStream => dataFetcher.stream;

  Future<bool> getAllClientMeetingList(int meetId) async {
    try {
      MeetingListModel data = await api.getAllClientMeetingList(meetId);
      handleSuccessWithReturn(data);

      // ToastUtil.showShortToast("Meeting list show successful");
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
