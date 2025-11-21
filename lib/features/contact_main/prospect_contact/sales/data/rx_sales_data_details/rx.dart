// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_sales_data_details/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_details_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetDataImportDetailsSalesRX
    extends RxResponseInt<DataImportDetailsModel> {
  final api = GetImportDataSalseDetailsApi.instance;

  GetDataImportDetailsSalesRX(
      {required super.empty, required super.dataFetcher});

  ValueStream get allMDataImportDetailsSalesStream => dataFetcher.stream;

  Future<bool> getDataImportDetailsSales(
    int customerId,
  ) async {
    try {
      DataImportDetailsModel data =
          await api.getDataImportDetailsSales(customerId);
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
