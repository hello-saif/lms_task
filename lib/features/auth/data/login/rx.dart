// ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages
import 'dart:developer';
// import 'package:adethpatterson/constants/app_constants.dart';
// import 'package:adethpatterson/feature/auth/sign_in/model/login_response_model.dart';
// import 'package:adethpatterson/helpers/di.dart';
// import 'package:adethpatterson/helpers/toast.dart';
// import 'package:adethpatterson/networks/rx_base.dart';
import 'package:dio/dio.dart';
import 'package:ims_task/constants/app_constants.dart';
import 'package:ims_task/features/auth/model/login_response_model.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:ims_task/networks/rx_base.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../networks/dio/dio.dart';
import 'api.dart';

final class LoginRx extends RxResponseInt<LoginResponseModel> {
  final api = LoginApi.instance;

  LoginRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> loginRx({
    required String email,
    required String password,
    required String deviceName,
  }) async {
    try {
      LoginResponseModel data = await api.loginApi(
        email: email,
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
  handleSuccessWithReturn(LoginResponseModel data) {
    final token = data.data?.accessToken;

    if (token == null || token.isEmpty) {
      throw Exception('Access token is missing from login response');
    }

    appData.write(kKeyAccessToken, token);
    appData.write(kKeyIsLoggedIn, true);

    DioSingleton.instance.update(token);

    dataFetcher.sink.add(data);
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 422) {
        ToastUtil.showShortToast(error.response?.data["message"] ?? "Error");
      } else {
        ToastUtil.showShortToast(error.response?.data["message"] ?? "Error");
      }
    } else {
      ToastUtil.showShortToast("An unexpected error occurred.");
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
  }
}
