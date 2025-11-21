import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_pdf_product/api.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_pdf_model.dart';

import '../../../../../../networks/rx_base.dart';

final class ProductPDFRx extends RxResponseInt<PdfGenerationResponseModel> {
  String? errorMessage;
  final api = ProductPDFApi.instance;

  ProductPDFRx({required super.empty, required super.dataFetcher});

  ValueStream<PdfGenerationResponseModel> get getFileData => dataFetcher.stream;

  Future<bool> deleteProduct(int id) async {
    try {
      final data = await api.getproductpdf(id);
      log('Data is here : $data');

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
