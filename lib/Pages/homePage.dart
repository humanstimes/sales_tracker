import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sales_tracker/class/homeScreenHelper.dart';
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
      appBar: AppBar(
        title: Text('Sales Tracker'),
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: () {
              // controller.exportToExcel();
              controller.exportAndShareExcel();
            },
            tooltip: 'Export to Excel',
          ),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              // Show add lead form
              helper.showForm(context, controller);
            },
            tooltip: 'Add Lead',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by name or lead ID',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: EdgeInsets.zero,
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.trim();
                });
              },
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: labels.map((lbl) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(lbl),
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
          SizedBox(height: 8),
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
                return Center(child: Text('No leads found.'));
              }
              return ListView.builder(
                itemCount: filteredLeads.length,
                itemBuilder: (context, index) {
                  final lead = filteredLeads[index];

                  // Ensure lead.comments is a List<LeadComment>
                  final comments = (lead.comments ?? []);

                  final latestComment = comments.isNotEmpty
                      ? comments.last
                      : null;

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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ListTile(
                            title: Row(
                              children: [
                                Text(
                                  lead.reminderDateTime != null
                                      ? "${lead.custName} [ Reminder : ${DateFormat('dd/MM/yyyy -- HH:mm').format(lead.reminderDateTime!)} ]"
                                      : '${lead.custName}',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: lead.reminderDateTime != null
                                        ? Colors.green
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Text(
                              'Number: ${lead.custNumber}\nLead ID: ${lead.leadId}',
                            ),
                            trailing: Row(
                              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.call,
                                    color: Colors.green,
                                    size: 30,
                                  ),
                                  onPressed: () {
                                    // Call logic
                                    helper.callLead(context, lead);
                                  },
                                ), //whatsapp button
                                InkWell(
                                  onTap: () {
                                    helper.whatsappLead(context, lead);
                                  },
                                  child: Container(
                                    child: Image.asset(
                                      'assets/image.png',
                                      height: 30,
                                      width: 30,
                                    ),
                                  ),
                                ), // Set Reminder button
                                IconButton(
                                  icon: Icon(
                                    Icons.timer,
                                    size: 30,
                                    color: Colors.blue,
                                  ),
                                  onPressed: () {
                                    _pickReminder(lead);
                                  },
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (comments.isNotEmpty) {
                                commentSheet(lead, comments);
                              }
                            },
                            child: Card(
                              color: Colors.blue.shade100,
                              margin: EdgeInsets.all(10),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: latestComment == null
                                    ? Text('No comments yet.')
                                    : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(latestComment.text),
                                          SizedBox(height: 4),
                                          Text(
                                            latestComment.dateTime,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  void commentSheet(lead, List comments) {
    commentController.clear(); // ✅ reset instead of re-creating

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // ✅ good practice for keyboard
      builder: (context) => Container(
        height: 400,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Comments List
            Expanded(
              child: ListView(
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
                          'yyyy-MM-dd HH:mm:ss',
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
