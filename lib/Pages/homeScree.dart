// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sales_tracker/class/homeScreenHelper.dart';
// import 'package:sales_tracker/models/lead.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:intl/intl.dart';
// import '../controllers/leadController.dart';

// class HomePage extends StatefulWidget {
//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final LeadController controller = Get.put(LeadController());
//   final HomePageHelper helper = HomePageHelper();
//   String selectedLabel = 'All';

//   List<String> labels = ['All', 'Booked', 'Interested', 'FOS', 'Referral'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Sales Tracker'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.download),
//             onPressed: () {
//               // controller.exportToExcel();
//             },
//             tooltip: 'Export to Excel',
//           ),
//           IconButton(
//             icon: Icon(Icons.add),
//             onPressed: () => helper.showForm(context, controller),
//             tooltip: 'Add Lead',
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 8),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: labels.map((lbl) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                   child: ChoiceChip(
//                     label: Text(lbl),
//                     selected: selectedLabel == lbl,
//                     onSelected: (selected) {
//                       setState(() {
//                         selectedLabel = lbl;
//                       });
//                     },
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//           SizedBox(height: 8),
//           Expanded(
//             child: Obx(() {
//               var filteredLeads = helper.filterLeads(controller.leads, selectedLabel);
//               if (filteredLeads.isEmpty) {
//                 return Center(child: Text('No leads found.'));
//               }
//               return ListView.builder(
//                 itemCount: filteredLeads.length,
//                 itemBuilder: (context, index) {
//                   final lead = filteredLeads[index];
//                   return GestureDetector(
//                     onLongPress: () => helper.showLeadOptions(context, controller, lead),
//                     child: Card(
//                       color: helper.getCardColor(lead.label),
//                       margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           ListTile(
//                             title: Text('${lead.custName}'),
//                             subtitle: Text('Number: ${lead.custNumber}\nLead ID: ${lead.leadId}'),
//                             trailing: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 IconButton(
//                                   icon: Icon(Icons.call, color: Colors.green),
//                                   onPressed: () => helper.callLead(context, lead),
//                                 ),
//                                 IconButton(
//                                   icon: Icon(Icons.chat, color: Colors.teal),
//                                   onPressed: () => helper.whatsappLead(context, lead),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Card(
//                             color: Colors.blue.shade100,
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Text(lead.comment),
//                             ),
//                             margin: EdgeInsets.all(10),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // // Add this method to your Lead model for editing
// // extension LeadCopyWith on Lead {
// //   Lead copyWith({
// //     String? custName,
// //     int? custNumber,
// //     int? leadId,
// //     String? label,
// //     String? dateTime,
// //     String? comment,
// //   }) {
// //     return Lead(
// //       custName: custName ?? this.custName,
// //       custNumber: custNumber ?? this.custNumber,
// //       leadId: leadId ?? this.leadId,
// //       label: label ?? this.label,
// //       dateTime: dateTime ?? this.dateTime,
// //       comment: comment ?? this.comment,
// //     );
// //   }
// // }
