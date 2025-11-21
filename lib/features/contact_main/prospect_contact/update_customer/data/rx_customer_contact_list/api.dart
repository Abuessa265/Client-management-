import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/model/customer_contact_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetCustomerContactApi {
  static final GetCustomerContactApi _singleton =
      GetCustomerContactApi._internal();
  GetCustomerContactApi._internal();
  static GetCustomerContactApi get instance => _singleton;

  Future<CustomerContactModel> getAllCustomerList() async {
    try {
      Response response = await getHttp(Endpoints.customerList());

      if (response.statusCode == 200) {
        final data =
            CustomerContactModel.fromRawJson(json.encode(response.data));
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
