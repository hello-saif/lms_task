import 'package:ims_task/features/auth/data/forgot_email/rx.dart';
import 'package:ims_task/features/auth/data/login/rx.dart';
import 'package:ims_task/features/auth/data/register/rx.dart';
import 'package:ims_task/features/auth/model/login_response_model.dart';
import 'package:ims_task/features/auth/model/register_response_model.dart';
import 'package:ims_task/features/courses/data/courses_details/rx.dart';
import 'package:ims_task/features/courses/data/courses_list/rx.dart';
import 'package:ims_task/features/courses/model/courses_details_response_mdoel.dart';
import 'package:ims_task/features/courses/model/courses_list_response_model.dart';
import 'package:ims_task/features/home/data/rx.dart';
import 'package:ims_task/features/home/model/dashboard_response_model.dart';
import 'package:ims_task/features/profile/data/get_profile/rx.dart';
import 'package:ims_task/features/profile/data/logout/rx.dart';
import 'package:ims_task/features/profile/model/profile_response_model.dart';
import 'package:rxdart/rxdart.dart';

LoginRx loginRxObj = LoginRx(
  empty: LoginResponseModel(),
  dataFetcher: BehaviorSubject<LoginResponseModel>(),
);
RegisterRx registerRxObj = RegisterRx(
  empty: RegisterResponseModel(),
  dataFetcher: BehaviorSubject<RegisterResponseModel>(),
);
//ForgotEmailRx
ForgotEmailRx forgotEmailRxObj = ForgotEmailRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);

//CoursesListRX
CoursesListRX coursesListRXObj = CoursesListRX(
  empty: CoursesLsitResponseModel(),
  dataFetcher: BehaviorSubject<CoursesLsitResponseModel>(),
);
//CoursesDetailsRX
CoursesDetailsRX coursesDetailsRXObj = CoursesDetailsRX(
  empty: CoursesDetailsResponseModel(),
  dataFetcher: BehaviorSubject<CoursesDetailsResponseModel>(),
);
//DashboardRX
DashboardRX dashboardRXObj = DashboardRX(
  empty: DashboardResponseModel(),
  dataFetcher: BehaviorSubject<DashboardResponseModel>(),
);
//ProfileRX

ProfileRX profileRXObj = ProfileRX(
  empty: ProfileResponseModel(),
  dataFetcher: BehaviorSubject<ProfileResponseModel>(),
);
//LogoutRx

LogoutRx logoutRxObj = LogoutRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
