// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_import_data_details/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_details_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetDataImportDetailsRX
    extends RxResponseInt<DataImportDetailsModel> {
  final api = GetImportDataDetailsApi.instance;

  GetDataImportDetailsRX({required super.empty, required super.dataFetcher});

  ValueStream get allMDataImportDetailsStream => dataFetcher.stream;

  Future<bool> getDataImportDetails(
    String slug,
  ) async {
    try {
      DataImportDetailsModel data = await api.getDataImportDetails(slug);
      handleSuccessWithReturn(data);

      // ToastUtil.showShortToast("Data Import Details successful");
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
