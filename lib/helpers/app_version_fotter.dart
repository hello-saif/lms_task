// import 'package:flutter/material.dart';
// import 'package:package_info_plus/package_info_plus.dart';

// class AppVersionFooter extends StatelessWidget {
//   final double hPad;

//   const AppVersionFooter({super.key, required this.hPad});

//   Future<String> _getVersionText() async {
//     final info = await PackageInfo.fromPlatform();
//     return 'App version ${info.version} (${info.buildNumber})';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: hPad),
//       child: Center(
//         child: FutureBuilder<String>(
//           future: _getVersionText(),
//           builder: (context, snapshot) {
//             final text = snapshot.data ?? 'App version —';
//             return Text(
//               text,
//               style: const TextStyle(
//                 fontSize: 12,
//                 color: Color(0xFFB9B9C3),
//                 fontWeight: FontWeight.w500,
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
