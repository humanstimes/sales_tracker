import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sales_tracker/controllers/leadController.dart';

class LeadComment {
  final LeadController controller = Get.find<LeadController>();
  final commentController = TextEditingController();
  final String text;
  final String dateTime;
  LeadComment({required this.text, required this.dateTime});

  Map<String, dynamic> toJson() => {'text': text, 'dateTime': dateTime};

  factory LeadComment.fromJson(Map<String, dynamic> json) =>
      LeadComment(text: json['text'], dateTime: json['dateTime']);
}
