// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class DynamicNavigationBar extends StatelessWidget {
//   final NavigationController navController = Get.put(NavigationController());

//   final List<Widget> pages = [HomePage(), Materials(), DownloadsPage()];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Obx(() => pages[navController.selectedIndex.value]),
//       bottomNavigationBar: Obx(
//         () => BottomNavigationBar(
//           currentIndex: navController.selectedIndex.value,
//           onTap: (index) {
//             navController.changeIndex(index);
//           },
//           items: [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.web),
//               label: 'IGNOU Officials',
//             ),
//             BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.download),
//               label: 'Downloads',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
