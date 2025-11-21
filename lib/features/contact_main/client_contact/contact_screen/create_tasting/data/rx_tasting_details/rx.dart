// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_tasting_details/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_details_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetClientTastingDetailsRX
    extends RxResponseInt<ProspectTastingDetailsModel> {
  final api = GetClientTastingDetailsApi.instance;

  GetClientTastingDetailsRX({required super.empty, required super.dataFetcher});

  ValueStream get allTastigListStream => dataFetcher.stream;

  Future<void> getAllClientTastingDetails(productId, int customerId) async {
    try {
      ProspectTastingDetailsModel data =
          await api.getClientTastingDetailsList(productId, customerId);
      // ToastUtil.showShortToast('Tastig details show successfull');
      handleSuccessWithReturn(data);
    } catch (error) {
      ToastUtil.showShortToast('Tastig details show unsuccessfull');
      return handleErrorWithReturn(error);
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
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
