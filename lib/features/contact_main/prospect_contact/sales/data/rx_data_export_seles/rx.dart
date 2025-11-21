import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_data_export_seles/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/model/sales_sxport_model.dart';

import '../../../../../../networks/rx_base.dart';

final class SalesDataExportRx extends RxResponseInt<SalesExportModel> {
  String? errorMessage;
  final api = DataExportSelesApi.instance;

  SalesDataExportRx({required super.empty, required super.dataFetcher});

  ValueStream<SalesExportModel> get getFileData => dataFetcher.stream;

  Future<SalesExportModel> dataExportSalse(int customerId) async {
    try {
      final data = await api.selesDataExport(customerId);
      // ToastUtil.showShortToast("Data export successful");
      handleSuccessWithReturn(data);
      return data;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        errorMessage = error.response!.data['message'];
      } else if (error.response!.data['code'] == 403) {
        errorMessage = error.response!.data['message'];
      } else {
        errorMessage = error.response!.data['message'];
      }
    }
    // log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
