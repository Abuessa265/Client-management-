// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_get_all_map_show/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/all_map_show_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../networks/rx_base.dart';

final class GetAllMapShowRX extends RxResponseInt<AllMapShowModel> {
  final api = GetAllMapShowApi.instance;

  GetAllMapShowRX({required super.empty, required super.dataFetcher});

  ValueStream<AllMapShowModel> get allProductListStream => dataFetcher.stream;
  Future<bool> getAllMapShow() async {
    try {
      final data = await api.getAllMap();

      handleSuccessWithReturn(data);
      // ToastUtil.showShortToast('All map show success');
      return true;
    } catch (error) {
      handleErrorWithReturn(error);
      return false;
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400 ||
          error.response!.statusCode == 404) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString(), name: "jahid2");
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
