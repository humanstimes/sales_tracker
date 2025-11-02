// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:sales_tracker/Widgets/textWidget.dart';
// import 'package:sales_tracker/class/homeScreenHelper.dart';
// import '../../models/lead.dart';

// class LeadTileWidget extends StatelessWidget {
//   final Lead lead;
//   final HomePageHelper helper;
//   final VoidCallback onCommentTap;
//   final VoidCallback onReminderTap;

//   const LeadTileWidget({
//     super.key,
//     required this.lead,
//     required this.helper,
//     required this.onCommentTap,
//     required this.onReminderTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final latestComment = lead.comments?.isNotEmpty == true
//         ? lead.comments!.last
//         : null;

//     Color cardColor = switch (lead.label) {
//       'Booked' => Colors.green.shade100,
//       'Interested' => Colors.blue.shade100,
//       'FOS' => Colors.orange.shade100,
//       _ => Colors.purple.shade100,
//     };

//     return Card(
//       color: cardColor,
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           ListTile(
//             title: TextWidget(
//               text: lead.reminderDateTime != null
//                   ? "${lead.custName} [ Reminder: ${DateFormat('dd/MM/yyyy -- HH:mm').format(lead.reminderDateTime!)} ]"
//                   : lead.custName,
//               fontSize: 15,
//               fontWeight: FontWeight.bold,
//               color: lead.reminderDateTime != null
//                   ? Colors.green
//                   : Colors.black,
//             ),
//             subtitle: Text(
//               'Number: ${lead.custNumber}\nLead ID: ${lead.leadId}',
//             ),
//             trailing: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.call, color: Colors.green, size: 30),
//                   onPressed: () => helper.callLead(context, lead),
//                 ),
//                 InkWell(
//                   onTap: () => helper.whatsappLead(context, lead),
//                   child: Image.asset('assets/image.png', height: 30, width: 30),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.timer, size: 30, color: Colors.blue),
//                   onPressed: onReminderTap,
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: onCommentTap,
//             child: Card(
//               color: Colors.blue.shade100,
//               margin: const EdgeInsets.all(10),
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: latestComment == null
//                     ? const Text('No comments yet.')
//                     : Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(latestComment.text),
//                           const SizedBox(height: 4),
//                           Text(
//                             latestComment.dateTime,
//                             style: const TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sales_tracker/Widgets/button_widget.dart';
import 'package:sales_tracker/Widgets/containerWidget.dart';
import 'package:sales_tracker/Widgets/dimension.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';

class ListTileWidget extends StatelessWidget {
  final String cus_name;
  final String mob_num;
  final DateTime? reminder;
  final String lead_id;
  final String? commentText;
  final String? commentTime;
  final VoidCallback? callTap;
  final latestcomment;
  final VoidCallback? cmtTap;
  final VoidCallback? msgTap;
  final VoidCallback? remiTap;
  const ListTileWidget({
    super.key,
    required this.callTap,
    required this.cmtTap,
    this.latestcomment,
    required this.cus_name,
    required this.mob_num,
    this.reminder,
    required this.remiTap,
    required this.msgTap,

    required this.lead_id,
    this.commentText,
    this.commentTime,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.all(D.h8),
          child: Column(
            spacing: 2,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                text: "Name: " + cus_name ?? 'No name',
                fontSize: D.t16,
                fontWeight: FontWeight.bold,
                overflow: TextOverflow.ellipsis,
              ),
              TextWidget(
                overflow: TextOverflow.ellipsis,
                fontSize: D.t13,
                color: reminder != null ? Colors.green : Colors.black,
                fontWeight: FontWeight.bold,
                text: reminder != null
                    ? "Reminder: ${DateFormat('dd/MM/yyyy HH:mm').format(reminder!)}"
                    : "Reminder: N/A",
              ),
              TextWidget(
                overflow: TextOverflow.ellipsis,

                text: 'Mob. No: ${mob_num}',
                fontSize: D.t13,
              ),
              TextWidget(
                overflow: TextOverflow.ellipsis,
                text: 'Lead ID: ${lead_id}',
                fontSize: D.t13,
              ),
            ],
          ),
        ),
        Column(
          children: [
            Row(
              spacing: D.w2,

              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.call, color: Colors.green, size: D.t28),
                  onPressed: callTap,
                ), //whatsapp button
                InkWell(
                  onTap: msgTap,

                  child: Image.asset(
                    'assets/image.png',
                    height: D.t28,
                    width: D.t28,
                  ),
                ), // Set Reminder button
                IconButton(
                  icon: Icon(Icons.timer, size: D.t28, color: Colors.blue),
                  onPressed: remiTap,
                ),
              ],
            ),
            GestureDetector(
              onTap: cmtTap,

              child: Card(
                color: Colors.blue.shade100,
                margin: EdgeInsets.all(D.t10),
                child: Padding(
                  padding: EdgeInsets.all(D.h8),
                  child: latestcomment == null
                      ? TextWidget(text: 'No comments yet.')
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 2,
                          children: [
                            TextWidget(
                              text: commentText ?? "N\A",
                              overflow: TextOverflow.ellipsis,
                              fontSize: D.t16,
                              fontWeight: FontWeight.bold,
                            ),
                            TextWidget(
                              text: commentTime ?? "No Comments",
                              overflow: TextOverflow.ellipsis,
                              fontSize: D.t13,
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
