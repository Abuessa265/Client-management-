// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_support_list/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/support_list_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../networks/rx_base.dart';

final class GetSupportListRX extends RxResponseInt<SupportListModel> {
  final api = GetSupportListApi.instance;

  GetSupportListRX({required super.empty, required super.dataFetcher});

  ValueStream get allTagListStream => dataFetcher.stream;
  Future<void> getAllTagList() async {
    try {
      SupportListModel data = await api.userSupportList();
      // ToastUtil.showShortToast('Support list loaded');
      handleSuccessWithReturn(data);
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
