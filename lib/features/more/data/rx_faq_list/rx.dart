// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_faq_list/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/faq_list_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../networks/rx_base.dart';

final class GetFaqListRX extends RxResponseInt<FaqListModel> {
  final api = GetFaqListApi.instance;

  GetFaqListRX({required super.empty, required super.dataFetcher});

  ValueStream get allFaqListStream => dataFetcher.stream;
  Future<void> getAllFaqList() async {
    try {
      FaqListModel data = await api.userFaqList();
      // ToastUtil.showShortToast('FAQ list loaded');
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
