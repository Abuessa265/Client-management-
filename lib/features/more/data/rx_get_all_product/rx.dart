// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_list_model.dart';
 import 'package:thibaudbdx_flutter/features/more/data/rx_get_all_product/api.dart';
 import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../networks/rx_base.dart';

final class GetProductlistRX extends RxResponseInt<ProductlistModel> {
  final api = GetProductListApi.instance;

  GetProductlistRX({required super.empty, required super.dataFetcher});

  ValueStream<ProductlistModel> get allProductListStream => dataFetcher.stream;
  Future<bool> getAllProductList() async {
    try {
      final data = await api.getAllProductList();
     
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
     
       handleErrorWithReturn(error);
      return false;
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400||error.response!.statusCode == 404) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString(), name: "jahid2");
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
