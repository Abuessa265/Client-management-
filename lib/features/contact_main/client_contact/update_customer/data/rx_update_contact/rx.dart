// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/rx_update_contact/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class CustomerUpdateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = customerUpdateApi.instance;

  CustomerUpdateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> customerUpdate({
    required int customerId,
    required String contact_type,
    required String company_name,
    required String owner_name,
    required String address,
    required String city,
    required String zip_code,
    required int phone,
    required String email,
    required String website,
    required String latitude,
    required String longitude,
    required String description,
    required List<int> tagsid,
  }) async {
    try {
      final data = await api.customerUpdate(
          customerId: customerId,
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
          tagsid: tagsid);

      log('Success is here : $data');

      handleSuccessWithReturn(data);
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
