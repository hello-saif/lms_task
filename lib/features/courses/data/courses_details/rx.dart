// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ims_task/features/courses/model/courses_details_response_mdoel.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../../../helpers/toast.dart';
import '../../../../../../../../networks/rx_base.dart';
import 'api.dart';

final class CoursesDetailsRX
    extends RxResponseInt<CoursesDetailsResponseModel> {
  final api = CoursesDetailsApi.instance;

  CoursesDetailsRX({required super.empty, required super.dataFetcher});

  ValueStream get articleSteam => dataFetcher.stream;

  Future<void> coursesDetailsRX({required String id}) async {
    try {
      CoursesDetailsResponseModel data = await api.coursesDetailsApi(id: id);
      handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 422) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
