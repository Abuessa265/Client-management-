// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_dtails_model.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_product_details/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../networks/rx_base.dart';

final class GetProductDetailsRX extends RxResponseInt<ProductDetailsModel> {
  final api = GetProductDetailsApi.instance;

  GetProductDetailsRX({required super.empty, required super.dataFetcher});

  ValueStream<ProductDetailsModel> get allProductListStream => dataFetcher.stream;
  Future<bool> getProductDetails(int ProductId ) async {
    try {
      final data = await api.getProductDetails(ProductId);
     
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
      if (error.response!.statusCode == 400) {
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
