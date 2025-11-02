class LeadComment {
  final String text;
  final String dateTime;

  LeadComment({required this.text, required this.dateTime});

  factory LeadComment.fromJson(Map<String, dynamic> json) =>
      LeadComment(text: json['text'] ?? '', dateTime: json['dateTime'] ?? '');

  Map<String, dynamic> toJson() => {'text': text, 'dateTime': dateTime};
}
