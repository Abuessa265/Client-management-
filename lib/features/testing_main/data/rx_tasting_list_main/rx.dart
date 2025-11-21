// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_tasting_list_main/api.dart';
import 'package:thibaudbdx_flutter/features/testing_main/model/main_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetMainTastingListRX extends RxResponseInt<MainTastingListModel> {
  final api = GetMainTastingApi.instance;

  GetMainTastingListRX({required super.empty, required super.dataFetcher});

  ValueStream get allMainTastigListStream => dataFetcher.stream;

  Future<void> getAllMainTastingList() async {
    try {
      MainTastingListModel data = await api.getAllMainTastingList();
      // ToastUtil.showShortToast('Main Tastig list show successfull');
      handleSuccessWithReturn(data);
    } catch (error) {
      ToastUtil.showShortToast('Main Tastig list show unsuccessfull');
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
