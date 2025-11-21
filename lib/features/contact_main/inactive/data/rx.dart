// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/inactive/data/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/inactive/model/inactive_model.dart';

import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetInactiveListRX extends RxResponseInt<InactiveModel> {
  final api = InactiveListApi.instance;

  GetInactiveListRX({required super.empty, required super.dataFetcher});

  ValueStream get allCustomerActivityStream => dataFetcher.stream;

  Future<bool> getInactiveList() async {
    try {
      InactiveModel data = await api.getInactive();
      // ToastUtil.showShortToast('Inactive list show successfully');
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Inactive list show unsuccessfully');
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
