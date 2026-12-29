// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:ims_task/features/courses/model/courses_list_response_model.dart';
import 'package:ims_task/helpers/rx_error.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../../../helpers/toast.dart';
import '../../../../../../../../networks/rx_base.dart';
import 'api.dart';

// final class CoursesListRX extends RxResponseInt<CoursesLsitResponseModel> {
//   final api = CoursesListApi.instance;

//   CoursesListRX({required super.empty, required super.dataFetcher});

//   ValueStream get articleSteam => dataFetcher.stream;

//   Future<void> coursesListRX() async {
//     try {
//       CoursesLsitResponseModel data = await api.coursesListApi();
//       handleSuccessWithReturn(data);
//     } catch (error) {
//       return handleErrorWithReturn(error);
//     }
//   }

//   @override
//   handleErrorWithReturn(dynamic error) {
//     if (error is DioException) {
//       if (error.response?.statusCode == 422) {
//         ToastUtil.showShortToast(error.response!.data["message"]);
//       } else {
//         ToastUtil.showShortToast(error.response!.data["message"]);
//       }
//     }
//     log(error.toString());
//     dataFetcher.sink.addError(error);
//     // throw error;
//     return false;
//   }
// }



final class CoursesListRX extends RxResponseInt<CoursesLsitResponseModel> {
  final api = CoursesListApi.instance;
  bool _loadingMore = false;

  CoursesListRX({required super.empty, required super.dataFetcher});

  ValueStream<CoursesLsitResponseModel> get coursesStream => dataFetcher.stream;

  Future<void> coursesListRX() async {
    try {
      handleSuccessWithReturn(await api.coursesListApi());
    } catch (error) {
      handleErrorWithReturn(error);
    }
  }

  Future<void> loadMore() async {
    final current = dataFetcher.valueOrNull;
    if (_loadingMore || current?.meta?.hasNext != true) return;
    _loadingMore = true;
    try {
      final next = await api.coursesListApi(
        page: (current!.meta!.page ?? 1) + 1,
      );
      // Skip if the list was refreshed while this page was loading.
      if (dataFetcher.isClosed || dataFetcher.valueOrNull != current) return;
      next.data = [...?current.data, ...?next.data];
      handleSuccessWithReturn(next);
    } catch (error) {
      ToastUtil.showShortToast(errorMessage(error));
    } finally {
      _loadingMore = false;
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    log(error.toString());
    if (dataFetcher.isClosed) return false;
    ToastUtil.showShortToast(errorMessage(error));
    dataFetcher.sink.addError(error);
    return false;
  }
}
