import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_data_export/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_export_model.dart';

import '../../../../../../networks/rx_base.dart';

final class DataExportRx extends RxResponseInt<DataExportModel> {
  String? errorMessage;
  final api = DataExportApi.instance;

  DataExportRx({required super.empty, required super.dataFetcher});

  ValueStream<DataExportModel> get getFileData => dataFetcher.stream;

  Future<DataExportModel> dataExport(String slug) async {
    try {
      final data = await api.getDataExport(slug);
      // ToastUtil.showShortToast("Data export successful");
      handleSuccessWithReturn(data);
      return data;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  // @override
  // handleSuccessWithReturn(data) async {
  //   totalDataClean();

  //   String? accessToken = data['token'];

  //   await appData.write(kKeyIsLoggedIn, true);
  //   await appData.write(kKeyAccessToken, accessToken);

  //   String token = appData.read(kKeyAccessToken);
  //   dataFetcher.sink.add(data);

  //   DioSingleton.instance.update(token);

  //   return data;

  //   // dataFetcher.sink.add(data);
  //   // return data;
  // }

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
