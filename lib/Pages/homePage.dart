// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../controllers/lead_controller.dart';
// import '../../helpers/homepage_helper.dart';
// import '../../models/lead.dart';
// import '../widgets/lead_tile_widget.dart';
// import '../widgets/text_widget.dart';
// import '../widgets/banner_ad_widget.dart';
// import 'package:intl/intl.dart';

// class HomePageView extends StatefulWidget {
//   const HomePageView({super.key});

//   @override
//   State<HomePageView> createState() => _HomePageViewState();
// }

// class _HomePageViewState extends State<HomePageView> {
//   final LeadController controller = Get.put(LeadController());
//   final HomePageHelper helper = HomePageHelper();
//   final TextEditingController commentController = TextEditingController();
//   String selectedLabel = 'Follow up';
//   String searchQuery = '';

//   @override
//   void dispose() {
//     commentController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final labels = ['Follow up', 'Booked', 'Interested', 'FOS', 'Referral'];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sales Tracker'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.download),
//             onPressed: controller.exportAndShareExcel,
//             tooltip: 'Export to Excel',
//           ),
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () => helper.showForm(context, controller),
//             tooltip: 'Add Lead',
//           ),
//         ],
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(56),
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               decoration: const InputDecoration(
//                 hintText: 'Search by name or lead ID',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (v) => setState(() => searchQuery = v.trim()),
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: labels.map((lbl) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 4),
//                   child: ChoiceChip(
//                     label: TextWidget(text: lbl),
//                     selected: selectedLabel == lbl,
//                     onSelected: (_) => setState(() => selectedLabel = lbl),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//           Expanded(
//             child: Obx(() {
//               final leads = selectedLabel == 'Follow up'
//                   ? controller.followUpLeads
//                   : controller.leads.where((lead) {
//                       final matchesLabel = lead.label == selectedLabel;
//                       final matchesSearch = searchQuery.isEmpty ||
//                           lead.custName
//                               .toLowerCase()
//                               .contains(searchQuery.toLowerCase()) ||
//                           lead.leadId.contains(searchQuery);
//                       return matchesLabel && matchesSearch;
//                     }).toList();

//               if (leads.isEmpty) {
//                 return const Center(child: TextWidget(text: 'No leads found.'));
//               }

//               return ListView.builder(
//                 itemCount: leads.length,
//                 itemBuilder: (context, i) {
//                   final lead = leads[i];
//                   return LeadTileWidget(
//                     lead: lead,
//                     helper: helper,
//                     onCommentTap: () => _showCommentsSheet(lead),
//                     onReminderTap: () => _pickReminder(lead),
//                   );
//                 },
//               );
//             }),
//           ),
//           const BannerAdWidget(),
//         ],
//       ),
//     );
//   }

//   void _showCommentsSheet(Lead lead) {
//     commentController.clear();
//     final comments = lead.comments ?? [];

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (_) => SizedBox(
//         height: 400,
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 children: comments.reversed.map((c) {
//                   return ListTile(
//                     title: Text(c.text, style: const TextStyle(fontSize: 18)),
//                     subtitle: Text(c.dateTime),
//                   );
//                 }).toList(),
//               ),
//             ),
//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: commentController,
//                     decoration: const InputDecoration(
//                       hintText: 'Add a comment',
//                       border: OutlineInputBorder(),
//                     ),
//                     maxLines: 3,
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.send, color: Colors.blue),
//                   onPressed: () {
//                     if (commentController.text.trim().isEmpty) return;
//                     lead.comments = (lead.comments ?? [])
//                       ..add(
//                         LeadComment(
//                           text: commentController.text.trim(),
//                           dateTime: DateFormat('yyyy-MM-dd HH:mm:ss')
//                               .format(DateTime.now()),
//                         ),
//                       );
//                     controller.saveLeads();
//                     Get.back();
//                   },
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _pickReminder(Lead lead) async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2100),
//     );
//     if (date == null) return;

//     final time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//     if (time == null) return;

//     final reminder = DateTime(date.year, date.month, date.day, time.hour, time.minute);
//     controller.setReminder(lead, reminder);
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sales_tracker/Pages/drawer_page.dart';
import 'package:sales_tracker/Widgets/app_bar_widget.dart';
import 'package:sales_tracker/Widgets/banner_ad.dart';
import 'package:sales_tracker/Widgets/dimension.dart';
import 'package:sales_tracker/Widgets/list_tile_widget.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';
import 'package:sales_tracker/class/homeScreenHelper.dart';
import 'package:sales_tracker/helper/coin_helper.dart';
import 'package:sales_tracker/models/lead.dart';
import '../controllers/leadController.dart';

//git branch -M main
//git push -u origin main

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomePageHelper helper = HomePageHelper();
  final LeadController controller = Get.put(LeadController());
  final commentController = TextEditingController();
  String selectedLabel = 'Follow up';
  String searchQuery = '';

  List<String> labels = [
    'Follow up',
    'Booked',
    'Interested',
    'FOS',
    'Referral',
  ];

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawers(),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(D.h100),
        child: AppBarWidget(title: "Sales Tracker", searchQuery: searchQuery),
      ),
      // appBar: AppBar(
      //   title: Text('Sales Tracker'),
      //   actions: [
      //     IconButton(
      //       icon: Icon(Icons.download),
      //       onPressed: () {
      //         // controller.exportToExcel();
      //         controller.exportAndShareExcel();
      //       },
      //       tooltip: 'Export to Excel',
      //     ),
      //     IconButton(
      //       icon: Icon(Icons.add),
      //       onPressed: () {
      //         // Show add lead form
      //         helper.showForm(context, controller);
      //       },
      //       tooltip: 'Add Lead',
      //     ),
      //   ],
      //   bottom: PreferredSize(
      //     preferredSize: Size.fromHeight(56),
      //     child: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      //       child: TextField(
      //         decoration: InputDecoration(
      //           hintText: 'Search by name or lead ID',
      //           prefixIcon: Icon(Icons.search),
      //           border: OutlineInputBorder(
      //             borderRadius: BorderRadius.circular(D.h8),
      //           ),
      //           contentPadding: EdgeInsets.zero,
      //         ),
      //         onChanged: (value) {
      //           setState(() {
      //             searchQuery = value.trim();
      //           });
      //         },
      //       ),
      //     ),
      //   ),
      // ),
      body: Column(
        children: [
          SizedBox(height: D.h8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: labels.map((lbl) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: TextWidget(text: lbl),
                    selected: selectedLabel == lbl,
                    onSelected: (selected) {
                      setState(() {
                        selectedLabel = lbl;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: D.h8),
          Expanded(
            child: Obx(() {
              List<Lead> filteredLeads;
              if (selectedLabel == 'Follow up') {
                filteredLeads = controller.followUpLeads;
              } else {
                filteredLeads = controller.leads.where((lead) {
                  final matchesLabel = lead.label == selectedLabel;
                  final matchesSearch =
                      searchQuery.isEmpty ||
                      lead.custName.toLowerCase().contains(
                        searchQuery.toLowerCase(),
                      ) ||
                      lead.leadId.toString().contains(searchQuery);
                  return matchesLabel && matchesSearch;
                }).toList();
              }

              if (filteredLeads.isEmpty) {
                return Center(child: TextWidget(text: 'No leads found.'));
              }
              return ListView.builder(
                itemCount: filteredLeads.length,
                itemBuilder: (context, index) {
                  final lead = filteredLeads[index];

                  // Ensure lead.comments is a List<LeadComment>
                  final comments = (lead.comments ?? []);

                  final latestComment = comments.isNotEmpty
                      ? comments.last
                      : LeadComment(text: "No comments yet.", dateTime: "");

                  return GestureDetector(
                    onLongPress: () =>
                        helper.showLeadOptions(context, controller, lead),
                    child: Card(
                      color: lead.label == 'Booked'
                          ? Colors.green.shade100
                          : lead.label == 'Interested'
                          ? Colors.blue.shade100
                          : lead.label == 'FOS'
                          ? Colors.orange.shade100
                          : Colors.purple.shade100,
                      margin: EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 6.0,
                      ),
                      child: ListTileWidget(
                        callTap: () {
                          AdCoinHelper.handleAdOrCoin(
                            context: context,
                            onAction: () {
                              helper.callLead(context, lead);
                            },
                          );
                        },
                        cmtTap: () {
                          commentSheet(lead, comments);
                        },
                        latestcomment: latestComment,
                        cus_name: lead.custName,
                        mob_num: lead.custNumber.toString(),
                        reminder: lead.reminderDateTime,
                        remiTap: () {
                          _pickReminder(lead);
                        },
                        msgTap: () {
                          AdCoinHelper.handleAdOrCoin(
                            context: context,
                            onAction: () {
                              helper.whatsappLead(context, lead);
                            },
                          );
                        },
                        lead_id: lead.leadId.toString(),
                        commentText: latestComment?.text,
                        commentTime: latestComment?.dateTime,
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          BannerAdWidget(),
        ],
      ),
    );
  }

  void commentSheet(lead, List comments) {
    commentController.clear(); // ✅ reset instead of re-creating

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // ✅ good practice for keyboard
      builder: (context) => Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Comments List
            ListView(
              padding: EdgeInsets.all(16),
              children: comments.reversed
                  .map(
                    (c) => ListTile(
                      title: Text(
                        c.text,
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        c.dateTime,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  )
                  .toList(),
            ),

            // Input Row
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // ✅ Wrap with Expanded so it takes available space
                  Expanded(
                    child: TextFormField(
                      controller: commentController,
                      decoration: InputDecoration(
                        labelText: 'Add a comment',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                    ),
                  ),
                  SizedBox(width: 8), // spacing between field & button
                  IconButton(
                    icon: Icon(Icons.send, color: Colors.blue),
                    onPressed: () {
                      if (commentController.text.trim().isEmpty) return;

                      final newComment = LeadComment(
                        text: commentController.text.trim(),
                        dateTime: DateFormat(
                          'dd-MM-yyyy HH:mm',
                        ).format(DateTime.now()),
                      );

                      setState(() {
                        final comments = (lead.comments ?? []).map<LeadComment>(
                          (c) {
                            if (c is LeadComment) return c;
                            return LeadComment.fromJson(c);
                          },
                        ).toList();

                        comments.add(newComment);
                        lead.comments = comments;
                      });
                      controller.saveLeads();
                      commentController.clear(); // ✅ Clear after adding
                      navigator?.pop(context); // Close the sheet
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickReminder(Lead lead) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    final reminderDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    controller.setReminder(lead, reminderDateTime);
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sales_tracker/class/homeScreenHelper.dart';
// import '../controllers/leadController.dart';

// class HomePage extends StatefulWidget {
//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final LeadController controller = Get.put(LeadController());
//   final HomePageHelper helper = HomePageHelper();
//   String searchQuery = '';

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
//         bottom: PreferredSize(
//           preferredSize: Size.fromHeight(56),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: 'Search by name or lead ID',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 contentPadding: EdgeInsets.zero,
//               ),
//               onChanged: (value) {
//                 setState(() {
//                   searchQuery = value.trim();
//                 });
//               },
//             ),
//           ),
//         ),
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
//               var filteredLeads = helper.filterLeads(
//                 controller.leads,
//                 selectedLabel,
//               );
//               if (filteredLeads.isEmpty) {
//                 return Center(child: Text('No leads found.'));
//               }
//               return ListView.builder(
//                 itemCount: filteredLeads.length,
//                 itemBuilder: (context, index) {
//                   final lead = filteredLeads[index];
//                   return GestureDetector(
//                     onLongPress: () =>
//                         helper.showLeadOptions(context, controller, lead),
//                     child: Card(
//                       color: helper.getCardColor(lead.label),
//                       margin: EdgeInsets.symmetric(
//                         horizontal: 10.0,
//                         vertical: 6.0,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           ListTile(
//                             title: Text('${lead.custName}'),
//                             subtitle: Text(
//                               'Date & Time: ${lead.dateTime}\nLead ID: ${lead.leadId}',
//                             ),
//                             trailing: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 IconButton(
//                                   icon: Icon(Icons.call, color: Colors.green),
//                                   onPressed: () =>
//                                       helper.callLead(context, lead),
//                                 ),
//                                 IconButton(
//                                   icon: Icon(Icons.chat, color: Colors.teal),
//                                   onPressed: () =>
//                                       helper.whatsappLead(context, lead),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Card(
//                             color: Colors.blue.shade100,
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Text(lead.comments.toString()),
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
