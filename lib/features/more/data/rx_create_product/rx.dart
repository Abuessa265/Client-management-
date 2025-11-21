// ignore_for_file: use_build_context_synchronously, non_constant_identifier_names

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';
import 'api.dart';

final class AddProductRx extends RxResponseInt<Map> {
  final api = AddProductApi.instance;

  AddProductRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> addprodct({
    required String wine_name,
    required String cuvee,
    required String type,
    required String color,
    required String soil_type,
    required String harvest_ageing,
    required String food,
    required String tasting_notes,
    required String awards,
    required String company_name,
    required String address,
    required String phone,
    required String email,
    required String website,
    File? image,
  }) async {
    try {
      Map data = await api.addprodct(
        wine_name: wine_name,
        cuvee: cuvee,
        type: type,
        color: color,
        soil_type: soil_type,
        harvest_ageing: harvest_ageing,
        food: food,
        tasting_notes: tasting_notes,
        awards: awards,
        company_name: company_name,
        address: address,
        phone: phone,
        email: email,
        website: website,
        image: image,
      );
      // log("Product successfully with data: $data");
      // ToastUtil.showShortToast('Product created');
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Error occured');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];
      if (message is String) {
        ToastUtil.showShortToast(message);
        return false;
      }

      if (message is Map) {
        final errorMessage =
            message.values.whereType<List>().map((e) => e.first).join("\n");
        ToastUtil.showShortToast(errorMessage);
        return false;
      }
    }

    final defaultMessage = "Something went wrong";
    ToastUtil.showShortToast(defaultMessage);
    return false;
  }
}
