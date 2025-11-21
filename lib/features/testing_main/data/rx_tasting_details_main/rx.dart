// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_tasting_details_main/api.dart';
import 'package:thibaudbdx_flutter/features/testing_main/model/main_tasting_details_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetMainTastingDetailsRX
    extends RxResponseInt<MainTastingDetailsModel> {
  final api = GetMainTastingDetailsApi.instance;

  GetMainTastingDetailsRX({required super.empty, required super.dataFetcher});

  ValueStream get allTastigDetailsStream => dataFetcher.stream;

  Future<void> getAllTastingDetailsMain(tastingId) async {
    try {
      MainTastingDetailsModel data =
          await api.getAllTastingDetailsMain(tastingId);
      // ToastUtil.showShortToast('Main Tastig details show successfull');
      handleSuccessWithReturn(data);
    } catch (error) {
      ToastUtil.showShortToast('Main Tastig details show unsuccessfull');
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
