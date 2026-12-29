import 'dart:async';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/common_widget/exit_button.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import '../constants/app_constants.dart';


Future<void> setInitValue() async {
  Map<String, dynamic> arabicDefault = {};
  await appData.writeIfNull(kKeyIsLoggedIn, false);
  await appData.writeIfNull(kKeyIsExploring, false);
  await appData.writeIfNull(kKeyIsFirstTime, true);
  appData.writeIfNull(kKeyLanguage, kKeyEnglish);
  appData.writeIfNull(kKeyCountryCode, countriesCode[kKeyEnglish]);
  appData.writeIfNull(kKeySelectedLocation, false);
  appData.writeIfNull(kKeyQuranArabic, arabicDefault);
  appData.writeIfNull(kKeyQuranTranslation, arabicDefault);
  appData.writeIfNull(kKeyQuranAudio, arabicDefault);
  appData.writeIfNull(kKeyQuranAudio, arabicDefault);
  appData.writeIfNull(kKeyScheduledPrayers, []);
//lisbon
  // appData.writeIfNull(kKeySelectedLat, 38.74631383626653);
  // appData.writeIfNull(kKeySelectedLng, -9.130169921874991);
//codemen
  await appData.writeIfNull(kKeySelectedLat, 22.818285677915657);
  await appData.writeIfNull(kKeySelectedLng, 89.5535583794117);

  var deviceInfo = DeviceInfoPlugin();
  if (Platform.isIOS) {
    var iosDeviceInfo = await deviceInfo.iosInfo;
    appData.writeIfNull(
        kKeyDeviceID, iosDeviceInfo.identifierForVendor); // unique ID on iOS
  } else if (Platform.isAndroid) {
    var androidDeviceInfo =
        await deviceInfo.androidInfo; // unique ID on Android
    appData.writeIfNull(kKeyDeviceID, androidDeviceInfo.id);
  }
  await Future.delayed(const Duration(seconds: 2));
}

String extractAndConvertAmPm(String time) {
  // Use a regular expression to find AM or PM
  final match = RegExp(r'(AM|PM)').firstMatch(time);

  // If a match is found, convert to lowercase and return; otherwise, return an empty string
  return match != null ? match.group(0)!.toLowerCase() : '';
}

String removeAmPm(String time) {
  // Use a regular expression to replace AM or PM with an empty string
  return time
      .replaceAll(RegExp(r'\s*(AM|PM)', caseSensitive: false), '')
      .trim();
}


Future<void> initiInternetChecker() async {
  InternetConnectionChecker.createInstance(
          checkTimeout: const Duration(seconds: 1),
          checkInterval: const Duration(seconds: 2))
      .onStatusChange
      .listen((status) {
    switch (status) {
      case InternetConnectionStatus.connected:
        ToastUtil.showShortToast('Data connection is available.'.tr);
        break;
      case InternetConnectionStatus.disconnected:
        ToastUtil.showNoInternetToast();
        break;
      case InternetConnectionStatus.slow:
        throw UnimplementedError();
    }
  });
}

Completer<T> wrapInCompleter<T>(Future<T> future) {
  final completer = Completer<T>();
  future.then(completer.complete).catchError(completer.completeError);
  return completer;
}

Future<void> getInvisible() async {
  Future.delayed(const Duration(milliseconds: 500), () {});
}


Future<File> getLocalFile(String filename) async {
  File f = File(filename);
  return f;
}

void showMaterialDialog(
  BuildContext context,
) {
  showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
            title: Text(
              "Do you want to exit the app?",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 18.sp,
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w700),
            ),
            actions: <Widget>[
              ExitButton(
                  name: "No".tr,
                  onCallBack: () {
                    Navigator.of(context).pop(false);
                  },
                  height: 30.sp,
                  minWidth: .3.sw,
                  borderRadius: 30.r,
                  color: Colors.black,
                  textStyle: GoogleFonts.montserrat(
                      fontSize: 17.sp,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700),
                  context: context),
              ExitButton(
                  name: "Yes".tr,
                  onCallBack: () {
                    if (Platform.isAndroid) {
                      SystemNavigator.pop();
                    } else if (Platform.isIOS) {
                      exit(0);
                    }
                  },
                  height: 30.sp,
                  minWidth: .3.sw,
                  borderRadius: 30.r,
                  color: AppColors.primaryColor,
                  textStyle: GoogleFonts.montserrat(
                      fontSize: 17.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w700),
                  context: context),
            ],
          ));
}

void rotation() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}

String formatDate(String inputDate) {
  // Parse the input date string into a DateTime object
  DateTime dateTime = DateTime.parse(inputDate);

  // Format the DateTime object into the desired output format
  String formattedDate = DateFormat(' d MMM y').format(dateTime);

  return formattedDate;
}

String formatDate2(String inputDate) {
  // Parse the input date string into a DateTime object
  DateTime dateTime = DateTime.parse(inputDate);
  // Format the DateTime object into the desired output format
  String formattedDate = DateFormat(' d/MM/yyyy').format(dateTime);

  return formattedDate;
}


Future<bool> isAndroid13OrHigher() async {
  final deviceInfo = DeviceInfoPlugin();
  final androidInfo = await deviceInfo.androidInfo;
  final version = androidInfo.version.sdkInt;
  return version >= 33; // Android 13 corresponds to SDK version 33
}

Future<void> requestScheduleExactAlarmPermission() async {
  await Permission.scheduleExactAlarm.request();
}

String convertTimeFormat(String input) {
  // Split the input string to get the time part
  List<String> parts = input.split(' ');
  String timePart = parts[0]; // "04:37"
  // Parse the time string into a DateTime object
  DateTime dateTime = DateFormat("HH:mm").parse(timePart);
  // Format the DateTime object to display as "hh:mm a"
  String formattedTime = DateFormat("hh:mm a").format(dateTime);
  return formattedTime; // "04:37 AM"
}

String getDayName(String input) {
  // Parse the input string to a DateTime object
  DateTime dateTime = DateFormat("dd-MM-yyyy").parse(input);
  // Format the DateTime object to display the full day name
  String dayName = DateFormat('EEEE').format(dateTime);
  return dayName; // e.g., "Sunday"
}

Future<void> selectImageFromCamera(
    BuildContext context, ValueNotifier<XFile?> imageFileNotifier) async {
  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(source: ImageSource.camera);
  if (pickedFile != null) {
    imageFileNotifier.value = pickedFile;
  }
  // Collapse the modal popup menu for hiding bottom sheet
  if (context.mounted) {
    Navigator.pop(context);
  }
}

Future<void> selectImageFromGallery(
    BuildContext context, ValueNotifier<XFile?> imageFileNotifier) async {
  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(source: ImageSource.gallery);
  if (pickedFile != null) {
    imageFileNotifier.value = pickedFile;
    // Collapse the modal popup menu for hiding bottom sheet
    if (context.mounted) {
      Navigator.pop(context);
    }
  }
}


String hideEmail(String email) {
  // Split the email into username and domain parts
  final parts = email.split('@');
  if (parts.length != 2) {
    throw const FormatException("Invalid email format");
  }
  final username = parts[0];
  final domain = parts[1];
  // Ensure at least the first two characters of the username are visible
  final visiblePart = username.length > 2 ? username.substring(0, 2) : username;
  // Replace the rest of the username with asterisks
  final hiddenPart = '*' * (username.length - visiblePart.length);
  // Return the obfuscated email
  return '$visiblePart$hiddenPart@$domain';
}

String formatTime(String inputDateTime) {
  // Parse the input string into a DateTime object
  DateTime dateTime = DateTime.parse(inputDateTime);

  // Format the DateTime to the desired format using DateFormat from the intl package
  String formattedTime = DateFormat('h:mm a').format(dateTime);

  return formattedTime;
}

String getInitials(String? firstName, String? lastName) {
  final f = (firstName?.trim().isNotEmpty ?? false) ? firstName!.trim()[0] : '';
  final l = (lastName?.trim().isNotEmpty ?? false) ? lastName!.trim()[0] : '';
  final result = (f + l).toUpperCase();
  return result.isEmpty ? 'SN' : result;
}
