// import 'lead_comment.dart';

// class Lead {
//   String custName;
//   String custNumber;
//   String leadId;
//   String label;
//   DateTime? reminderDateTime;
//   List<LeadComment>? comments;

//   Lead({
//     required this.custName,
//     required this.custNumber,
//     required this.leadId,
//     required this.label,
//     this.reminderDateTime,
//     this.comments,
//   });

//   factory Lead.fromJson(Map<String, dynamic> json) {
//     return Lead(
//       custName: json['custName'] ?? '',
//       custNumber: json['custNumber'] ?? '',
//       leadId: json['leadId'] ?? '',
//       label: json['label'] ?? 'Follow up',
//       reminderDateTime: json['reminderDateTime'] != null
//           ? DateTime.parse(json['reminderDateTime'])
//           : null,
//       comments: (json['comments'] as List?)
//           ?.map((c) => LeadComment.fromJson(c))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//     'custName': custName,
//     'custNumber': custNumber,
//     'leadId': leadId,
//     'label': label,
//     'reminderDateTime': reminderDateTime?.toIso8601String(),
//     'comments': comments?.map((c) => c.toJson()).toList(),
//   };
// }

class Lead {
  String custName;
  int custNumber;
  int leadId;
  String label;
  String dateTime;
  List<LeadComment> comments;
  DateTime? reminderDateTime;

  Lead({
    required this.custName,
    required this.custNumber,
    required this.leadId,
    required this.label,
    required this.dateTime,
    List<LeadComment>? comments,
    this.reminderDateTime,
  }) : comments = comments ?? [];

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      custName: json['custName'] as String,
      custNumber: json['custNumber'] is int
          ? json['custNumber']
          : int.tryParse(json['custNumber'].toString()) ?? 0,
      leadId: json['leadId'] is int
          ? json['leadId']
          : int.tryParse(json['leadId'].toString()) ?? 0,
      label: json['label'] as String,
      dateTime: json['dateTime'] as String,
      comments:
          (json['comments'] as List<dynamic>?)
              ?.map((e) => LeadComment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      reminderDateTime: json['reminderDateTime'] != null
          ? DateTime.parse(json['reminderDateTime'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'custName': custName,
      'custNumber': custNumber,
      'leadId': leadId,
      'label': label,
      'dateTime': dateTime,
      'comments': comments.map((e) => e.toJson()).toList(),
      'reminderDateTime': reminderDateTime?.toIso8601String(),
    };
  }
}

class LeadComment {
  final String text;
  final String dateTime;
  LeadComment({required this.text, required this.dateTime});

  Map<String, dynamic> toJson() => {'text': text, 'dateTime': dateTime};

  factory LeadComment.fromJson(Map<String, dynamic> json) =>
      LeadComment(text: json['text'], dateTime: json['dateTime']);
}

// class Lead {
//   String custName;
//   int custNumber;
//   int leadId;
//   String label;
//   String dateTime;
//   String comment;

//   Lead({
//     required this.custName,
//     required this.custNumber,
//     required this.leadId,
//     required this.label,
//     required this.dateTime,
//     required this.comment,
//   });

//   factory Lead.fromJson(Map<String, dynamic> json) {
//     return Lead(
//       custName: json['custName'] as String,
//       custNumber: json['custNumber'] is int
//           ? json['custNumber']
//           : int.tryParse(json['custNumber'].toString()) ?? 0,
//       leadId: json['leadId'] is int
//           ? json['leadId']
//           : int.tryParse(json['leadId'].toString()) ?? 0,
//       label: json['label'] as String,
//       dateTime: json['dateTime'] as String,
//       comment: json['comment'] as String,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'custName': custName,
//       'custNumber': custNumber,
//       'leadId': leadId,
//       'label': label,
//       'dateTime': dateTime,
//       'comment': comment,
//     };
//   }
// }

//this method to your Lead model for editing
extension LeadCopyWith on Lead {
  Lead copyWith({
    String? custName,
    int? custNumber,
    int? leadId,
    String? label,
    String? dateTime,
    String? comment,
  }) {
    return Lead(
      custName: custName ?? this.custName,
      custNumber: custNumber ?? this.custNumber,
      leadId: leadId ?? this.leadId,
      label: label ?? this.label,
      dateTime: dateTime ?? this.dateTime,
    );
  }
}
