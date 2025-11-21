import 'dart:convert';
 import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_list_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetProductListApi {
  static final GetProductListApi _singleton = GetProductListApi._internal();
  GetProductListApi._internal();
  static GetProductListApi get instance => _singleton;

  Future<ProductlistModel> getAllProductList() async {
    try {
      Response response = await getHttp(Endpoints.getallproduct());

      if (response.statusCode == 200) {
        final data = ProductlistModel.fromRawJson(json.encode(response.data));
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
