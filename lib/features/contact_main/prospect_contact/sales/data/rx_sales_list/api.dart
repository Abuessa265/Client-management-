import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/model/customer_sales_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CustomerSalesListApi {
  static final CustomerSalesListApi _singleton =
      CustomerSalesListApi._internal();
  CustomerSalesListApi._internal();
  static CustomerSalesListApi get instance => _singleton;

  Future<CustomerSalesListModel> getSalesList(int customerId) async {
    try {
      Response response = await getHttp(Endpoints.salesList(customerId));

      if (response.statusCode == 200) {
        final data =
            CustomerSalesListModel.fromRawJson(json.encode(response.data));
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
