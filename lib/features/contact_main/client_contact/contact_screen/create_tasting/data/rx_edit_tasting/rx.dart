// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_edit_tasting/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../networks/rx_base.dart';

final class ClientTastingEditRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = ClientTastingEditApi.instance;

  ClientTastingEditRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> clientTastingEdit({
    required String tastingId,
    required String customer_id,
    required String Name,
    required String Date,
    required String Time,
    required String Description,
    required List<dynamic> ProductId,
  }) async {
    try {
      final data = await api.clientTastingEdit(
        tastingId: tastingId,
        Customer_id: customer_id,
        Name: Name,
        Date: Date,
        Time: Time,
        Description: Description,
        ProductId: ProductId,
      );

      // log('Success is here : $data');
      // ToastUtil.showShortToast('Prospect tasting edit successfull');

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Prospect tasting edit unsuccessfull');
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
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
