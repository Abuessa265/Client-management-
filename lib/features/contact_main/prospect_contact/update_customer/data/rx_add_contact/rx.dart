import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/rx_add_contact/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class CustomerCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = customerCreateApi.instance;

  CustomerCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> customerCreate({
    required String contact_type,
    required String company_name,
    required String owner_name,
    required String address,
    String? city,
    String? zip_code,
    required int phone,
    required String email,
    required String website,
    required String latitude,
    required String longitude,
    required String description,
    required List<int> tagsid,
  }) async {
    try {
      final data = await api.customerCreate(
        contact_type: contact_type,
        company_name: company_name,
        owner_name: owner_name,
        address: address,
        city: city,
        zip_code: zip_code,
        phone: phone,
        email: email,
        website: website,
        latitude: latitude,
        longitude: longitude,
        description: description,
        tagsid: tagsid,
      );

      // log('Success is here : $data');

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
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
