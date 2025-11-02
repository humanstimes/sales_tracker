// import 'package:com.amitonmission.ignou_free/Widgets/dimension.dart';
// import 'package:com.amitonmission.ignou_free/Widgets/textWidget.dart';
// import 'package:com.amitonmission.ignou_free/pages/website_downloads.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:com.amitonmission.ignou_free/controller/webView_controller.dart';
// import 'package:webview_flutter/webview_flutter.dart';

// class WebViewScreen extends StatefulWidget {
//   final String url;
//   const WebViewScreen(this.url, {Key? key}) : super(key: key);

//   @override
//   State<WebViewScreen> createState() => _WebViewScreenState();
// }

// class _WebViewScreenState extends State<WebViewScreen> {
// //  late MyWebViewController webViewController;

//   @override
//   void initState() {
//     super.initState();
//     webViewController = Get.put(MyWebViewController(widget.url, context));

//     // Provide context for snackbars
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       webViewController.appContext = context;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       top: true,
//       child: Scaffold(
//         appBar: AppBar(
//           title: TextWidget(
//             text: "Ignou Officials",
//             fontSize: D.t20,
//             fontWeight: FontWeight.bold,
//           ),
//           centerTitle: true,
//           actions: [
//             IconButton(
//               icon: Icon(Icons.download),
//               onPressed: () {
//                 Get.to(WebsiteDownloadsPage());
//               },
//             ),
//           ],
//         ),
//         body: Obx(() {
//           if (webViewController.isDownloading.value) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(color: Colors.blue),
//                   SizedBox(height: 12),
//                   Text("Downloading file...", style: TextStyle(fontSize: 16)),
//                 ],
//               ),
//             );
//           }

//           if (webViewController.isLoading.value) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(color: Colors.black),
//                   SizedBox(height: 8),
//                   Text("Loading Website...", style: TextStyle(fontSize: 16)),
//                 ],
//               ),
//             );
//           }

//           return WebViewWidget(controller: webViewController.webViewController);
//         }),
//       ),
//     );
//   }
// }
