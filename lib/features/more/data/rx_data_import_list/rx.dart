// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_data_import_list/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_list_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../networks/rx_base.dart';

final class DataImportListRX extends RxResponseInt<DataImportListModel> {
  final api = GetDataImportListApi.instance;

  DataImportListRX({required super.empty, required super.dataFetcher});

  ValueStream get allTagListStream => dataFetcher.stream;
  Future<void> getDataImportList() async {
    try {
      DataImportListModel data = await api.getDataImportList();
      handleSuccessWithReturn(data);
      // ToastUtil.showShortToast('Data list show success');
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
