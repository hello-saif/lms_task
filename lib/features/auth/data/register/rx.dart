// ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ims_task/constants/app_constants.dart';
import 'package:ims_task/features/auth/model/register_response_model.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:ims_task/networks/dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class RegisterRx extends RxResponseInt<RegisterResponseModel> {
  final api = RegisterApi.instance;

  RegisterRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> registerRx({
    required String name,
    required String email,
    required String password,
    required String deviceName,
  }) async {
    try {
      RegisterResponseModel data = await api.registerApi(
        email: email,
        name: name,
        password: password,
        deviceName: deviceName,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      handleErrorWithReturn(error);
      return false;
    }
  }

  @override
  handleSuccessWithReturn(RegisterResponseModel data) {
    final token = data.data?.accessToken;

    if (token == null || token.isEmpty) {
      throw Exception('Access token is missing from login response');
    }

    appData.write(kKeyAccessToken, token);
    DioSingleton.instance.update(token);
    dataFetcher.sink.add(data);
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
