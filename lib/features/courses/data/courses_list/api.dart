import 'package:dio/dio.dart';
import 'package:ims_task/features/courses/model/courses_list_response_model.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '../../../../../../../../networks/endpoints.dart';
import '../../../../../../../../networks/exception_handler/data_source.dart';

// final class CoursesListApi {
//   static final CoursesListApi _singleton = CoursesListApi._internal();
//   CoursesListApi._internal();
//   static CoursesListApi get instance => _singleton;

//   Future<CoursesLsitResponseModel> coursesListApi() async {
//     try {
//       Response response = await getHttp(Endpoints.courses());
//       if (response.statusCode == 200) {
//         // final data = json.decode(json.encode(response.data));
//         final data = CoursesLsitResponseModel.fromRawJson(
//           json.encode(response.data),
//         );
//         return data;
//       } else {
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (error) {
//       rethrow;
//     }
//   }
// }

final class CoursesListApi {
  static final CoursesListApi _singleton = CoursesListApi._internal();
  CoursesListApi._internal();
  static CoursesListApi get instance => _singleton;

  Future<CoursesLsitResponseModel> coursesListApi({int page = 1}) async {
    final uri = Uri.parse(Endpoints.courses());
    final path = uri
        .replace(queryParameters: {...uri.queryParameters, 'page': '$page'})
        .toString();

    final Response response = await getHttp(path);
    if (response.statusCode == 200) {
      return CoursesLsitResponseModel.fromJson(response.data);
    }
    throw DataSource.DEFAULT.getFailure();
  }
}
