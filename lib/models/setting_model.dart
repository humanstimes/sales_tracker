class LeadSettings {
  bool isLeadIdMandatory;
  int maxLeadIdDigits;

  LeadSettings({this.isLeadIdMandatory = true, this.maxLeadIdDigits = 9});

  factory LeadSettings.fromJson(Map<String, dynamic> json) {
    return LeadSettings(
      isLeadIdMandatory: json['isLeadIdMandatory'] ?? true,
      maxLeadIdDigits: json['maxLeadIdDigits'] ?? 9,
    );
  }

  Map<String, dynamic> toJson() => {
    'isLeadIdMandatory': isLeadIdMandatory,
    'maxLeadIdDigits': maxLeadIdDigits,
  };
}
