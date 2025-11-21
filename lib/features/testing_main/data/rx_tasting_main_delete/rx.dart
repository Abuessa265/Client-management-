import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_tasting_main_delete/api.dart';
 
import '../../../../../../networks/rx_base.dart';

final class TastingDeleteMainRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = TastingMainDeleteApi.instance;

  TastingDeleteMainRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> tastingDeleteMain(int tastingId) async {
    try {
      final data = await api.tastingMainDelete(tastingId = tastingId);
      // log('Data is here : $data');

      // ToastUtil.showShortToast('Tasting main deleted successfully');

      handleSuccessWithReturn(data as Map);
      return true;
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
