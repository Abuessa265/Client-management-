// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_tasting_list/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetClientTastingListRX
    extends RxResponseInt<ProspectTastingListModel> {
  final api = GetClientTastingApi.instance;

  GetClientTastingListRX({required super.empty, required super.dataFetcher});

  ValueStream get allTastigListStream => dataFetcher.stream;

  Future<void> getAllClientTastingList(int customerId) async {
    try {
      ProspectTastingListModel data =
          await api.getAllClientTastingList(customerId);
      // ToastUtil.showShortToast('Tastig list show successfull');
      handleSuccessWithReturn(data);
    } catch (error) {
      ToastUtil.showShortToast('Tastig list show unsuccessfull');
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
