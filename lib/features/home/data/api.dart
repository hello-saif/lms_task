import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:ims_task/features/home/model/dashboard_response_model.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '../../../../../../../../networks/endpoints.dart';
import '../../../../../../../../networks/exception_handler/data_source.dart';

final class DashboardApi {
  static final DashboardApi _singleton = DashboardApi._internal();
  DashboardApi._internal();
  static DashboardApi get instance => _singleton;

  Future<DashboardResponseModel> dashboardApi() async {
    try {
      Response response = await getHttp(Endpoints.dashboard());
      if (response.statusCode == 200) {
        // final data = json.decode(json.encode(response.data));
        final data = DashboardResponseModel.fromRawJson(
          json.encode(response.data),
        );
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
