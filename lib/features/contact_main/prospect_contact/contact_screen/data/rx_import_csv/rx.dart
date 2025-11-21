// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_import_csv/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../networks/rx_base.dart';

final class ImportCsvFileRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = importCsvFileApi.instance;

  ImportCsvFileRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> ImportCsv({
    required File? file,
  }) async {
    try {
      final data = await api.importCsv(
        csvFile: file,
      );

      // ToastUtil.showShortToast("Csv file upload successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      ToastUtil.showShortToast("Error here");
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
