import 'dart:io';

import 'package:excel/excel.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/lead.dart';
import 'package:share_plus/share_plus.dart';

class LeadController extends GetxController {
  var leads = <Lead>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadLeads();
  }

  Future<void> saveLeads() async {
    final prefs = await SharedPreferences.getInstance();
    final leadsJson = leads.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList('leads', leadsJson);
  }

  Future<void> loadLeads() async {
    final prefs = await SharedPreferences.getInstance();
    final leadsJson = prefs.getStringList('leads') ?? [];
    leads.value = leadsJson.map((e) => Lead.fromJson(jsonDecode(e))).toList();
  }

  Future<void> addLead(
    String custName,
    int custNumber,
    int leadId,
    String label,
    String dateTime,
    String comment,
  ) async {
    final lead = Lead(
      custName: custName,
      custNumber: custNumber,
      leadId: leadId,
      label: label,
      dateTime: dateTime,
      comments: comment.isNotEmpty
          ? [LeadComment(text: comment, dateTime: dateTime)]
          : [],
    );
    leads.add(lead);
    await _saveLeads();
  }

  Future<void> _saveLeads() async {
    final prefs = await SharedPreferences.getInstance();
    final leadsJson = leads.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList('leads', leadsJson);
  }

  // Set a reminder for a specific lead
  void setReminder(Lead lead, DateTime reminder) {
    lead.reminderDateTime = reminder;
    leads.refresh(); // notify listeners
    saveLeads();
  }

  // Get leads for today’s follow-up
  List<Lead> get followUpLeads {
    final today = DateTime.now();
    return leads.where((lead) {
      if (lead.reminderDateTime == null) return false;
      return lead.reminderDateTime!.year == today.year &&
          lead.reminderDateTime!.month == today.month &&
          lead.reminderDateTime!.day == today.day;
    }).toList();
  }

  Future<String> exportToExcel() async {
    final excel = Excel.createExcel();
    final Sheet sheet = excel['Leads'];

    sheet.appendRow([
      TextCellValue('Lead ID'),
      TextCellValue('Customer Name'),
      TextCellValue('Customer Number'),
      TextCellValue('Label'),
      TextCellValue('Created Date'),
      TextCellValue('Reminder Date'),
      TextCellValue('Comments'),
    ]);

    for (var lead in leads) {
      final commentsString = lead.comments
          .map((c) => "[${c.dateTime}] ${c.text}")
          .join("\n");

      sheet.appendRow([
        IntCellValue(lead.leadId),
        TextCellValue(lead.custName),
        IntCellValue(lead.custNumber),
        TextCellValue(lead.label),
        TextCellValue(lead.dateTime),
        TextCellValue(
          lead.reminderDateTime != null
              ? lead.reminderDateTime!.toString()
              : '',
        ),
        TextCellValue(commentsString),
      ]);
    }
    // Save the file
    final directory = await getApplicationDocumentsDirectory();
    final path = "${directory.path}/leads_export.xlsx";
    final fileBytes = excel.save();
    if (fileBytes == null) return "Failed to export";

    File(path)
      ..createSync(recursive: true)
      ..writeAsBytesSync(fileBytes);

    return path;
  }

  /// ✅ Export & Share
  Future<void> exportAndShareExcel() async {
    final path = await exportToExcel();
    final file = File(path);

    if (await file.exists()) {
      await Share.shareXFiles([
        XFile(file.path),
      ], text: "Here is the exported Sales Tracker leads report 📊");
    } else {
      Get.snackbar("Error", "Export failed. File not found.");
    }
  }
}
