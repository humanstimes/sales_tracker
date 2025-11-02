// import 'package:flutter/material.dart';
// import 'package:get/get_instance/get_instance.dart';
// import 'package:get/state_manager.dart';
// import 'package:sales_tracker/controllers/leadController.dart';

// class ReminderClass {
//   final LeadController controller = Get.put(LeadController());
//   late BuildContext context;
//   final lead;
//   Future<void> pickReminder(Lead lead) async {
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

//     final reminderDateTime = DateTime(
//       date.year,
//       date.month,
//       date.day,
//       time.hour,
//       time.minute,
//     );

//     controller.setReminder(lead, reminderDateTime);
//   }
// }
