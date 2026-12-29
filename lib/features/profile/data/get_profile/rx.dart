// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ims_task/features/profile/model/profile_response_model.dart';
import 'package:ims_task/helpers/rx_error.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../../helpers/toast.dart';
import '../../../../../../../networks/rx_base.dart';
import 'api.dart';

final class ProfileRX extends RxResponseInt<ProfileResponseModel> {
  final api = ProfileApi.instance;

  ProfileRX({required super.empty, required super.dataFetcher});

  ValueStream get articleSteam => dataFetcher.stream;

  Future<void> profileRX() async {
    try {
      ProfileResponseModel data = await api.profileApi();
      handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    log(error.toString());
    // 403 hole toast lagbe na, screen e message dekhabe
    final forbidden =
        error is DioException && error.response?.statusCode == 403;
    if (!forbidden) ToastUtil.showShortToast(errorMessage(error));
    dataFetcher.sink.addError(error);
    return false;
  }
}
