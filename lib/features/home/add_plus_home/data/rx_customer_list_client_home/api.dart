import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/model/customer_list_home_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CustomerListClientHomeApi {
  static final CustomerListClientHomeApi _singleton =
      CustomerListClientHomeApi._internal();
  CustomerListClientHomeApi._internal();
  static CustomerListClientHomeApi get instance => _singleton;

  Future<CustomerListHomeModel> getCustomerListClientHome() async {
    try {
      Response response = await getHttp(Endpoints.customerListHomeClient());

      if (response.statusCode == 200) {
        final data =
            CustomerListHomeModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
