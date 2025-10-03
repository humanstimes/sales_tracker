// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:sales_tracker/controllers/leadController.dart';

// class HomePage extends StatelessWidget {
//   final LeadController controller = Get.put(LeadController());

//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController custNameController = TextEditingController();
//   final TextEditingController custNumberController = TextEditingController();
//   final TextEditingController leadIdController = TextEditingController();
//   final TextEditingController commentController = TextEditingController();
//   String label = 'Interested';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Sales Tracker'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.download),
//             onPressed: () {
//               //  controller.exportToExcel();
//             },
//             tooltip: 'Export to Excel',
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   TextFormField(
//                     controller: custNameController,
//                     decoration: InputDecoration(labelText: 'Customer Name'),
//                     validator:
//                         (value) =>
//                             value == null || value.isEmpty ? 'Required' : null,
//                   ),
//                   TextFormField(
//                     controller: custNumberController,
//                     decoration: InputDecoration(labelText: 'Customer Number'),
//                     keyboardType: TextInputType.number,
//                     maxLength: 10,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) return 'Required';
//                       if (value.length != 10) return 'Must be 10 digits';
//                       if (int.tryParse(value) == null) return 'Invalid number';
//                       return null;
//                     },
//                   ),
//                   TextFormField(
//                     controller: leadIdController,
//                     decoration: InputDecoration(labelText: 'Lead ID'),
//                     keyboardType: TextInputType.number,
//                     maxLength: 9,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) return 'Required';
//                       if (value.length != 9) return 'Must be 9 digits';
//                       if (int.tryParse(value) == null) return 'Invalid number';
//                       return null;
//                     },
//                   ),
//                   DropdownButtonFormField<String>(
//                     value: label,
//                     items: [
//                       DropdownMenuItem(
//                         child: Text('Interested'),
//                         value: 'Interested',
//                       ),
//                       DropdownMenuItem(child: Text('Booked'), value: 'Booked'),
//                       DropdownMenuItem(
//                         child: Text('Referral'),
//                         value: 'Referral',
//                       ),
//                     ],
//                     onChanged: (val) {
//                       label = val!;
//                     },
//                     decoration: InputDecoration(labelText: 'Label'),
//                   ),
//                   TextFormField(
//                     controller: commentController,
//                     decoration: InputDecoration(labelText: 'Comment'),
//                   ),
//                   SizedBox(height: 10),
//                   ElevatedButton(
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         controller.addLead(
//                           custNameController.text,
//                           int.parse(custNumberController.text),
//                           int.parse(leadIdController.text),
//                           label,
//                           DateFormat(
//                             'yyyy-MM-dd HH:mm:ss',
//                           ).format(DateTime.now()),
//                           commentController.text,
//                         );
//                         custNameController.clear();
//                         custNumberController.clear();
//                         leadIdController.clear();
//                         commentController.clear();
//                         FocusScope.of(context).unfocus();
//                       }
//                     },
//                     child: Text('Create New Lead'),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: Obx(() {
//                 return ListView.builder(
//                   itemCount: controller.leads.length,
//                   itemBuilder: (context, index) {
//                     final lead = controller.leads[index];
//                     return Card(
//                       child: ListTile(
//                         title: Text('${lead.custName} (${lead.label})'),
//                         subtitle: Text(
//                           'Number: ${lead.custNumber}\nLead ID: ${lead.leadId}\nDate: ${lead.dateTime}\nComment: ${lead.comment}',
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
