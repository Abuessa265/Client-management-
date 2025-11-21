// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_dtails_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetProductDetailsApi {
  static final GetProductDetailsApi _singleton =
      GetProductDetailsApi._internal();
  GetProductDetailsApi._internal();
  static GetProductDetailsApi get instance => _singleton;

  Future<ProductDetailsModel> getProductDetails(int ProductId) async {
    try {
      Response response = await getHttp(Endpoints.productDetails(ProductId));

      if (response.statusCode == 200) {
        final data =
            ProductDetailsModel.fromRawJson(json.encode(response.data));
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
