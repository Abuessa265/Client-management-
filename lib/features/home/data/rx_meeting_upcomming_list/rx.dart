// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/home/data/rx_meeting_upcomming_list/api.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_meeting_list_model.dart';

import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetMeetingUpcommingListRX
    extends RxResponseInt<UpcommigMeetingListModel> {
  final api = UpcommingMeetingListApi.instance;

  GetMeetingUpcommingListRX({required super.empty, required super.dataFetcher});

  ValueStream get allMeetingUpcommingListStream => dataFetcher.stream;

  Future<bool> getMeetingUpcommingList() async {
    try {
      UpcommigMeetingListModel data = await api.getUpcommingMeetingList();
      handleSuccessWithReturn(data);
      //ToastUtil.showShortToast('Upcomming Meeting List success');
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Upcomming Meeting List unsuccess');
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
