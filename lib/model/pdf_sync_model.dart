class PdfSyncModel {
  final String id;
  final String title;
  final String subject;
  final String description;
  final String filePath;
  final DateTime uploadDate;
  final String syncStatus;

  PdfSyncModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.description,
    required this.filePath,
    required this.uploadDate,
    required this.syncStatus,
  });

  PdfSyncModel copyWith({
    String? title,
    String? subject,
    String? description,
    String? filePath,
    DateTime? uploadDate,
    String? syncStatus,
  }) {
    return PdfSyncModel(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      description: description ?? this.description,
      filePath: filePath ?? this.filePath,
      uploadDate: uploadDate ?? this.uploadDate,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'description': description,
      'filePath': filePath,
      'uploadDate': uploadDate.toIso8601String(),
      'syncStatus': syncStatus,
    };
  }

  factory PdfSyncModel.fromJson(Map<String, dynamic> json) {
    return PdfSyncModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subject: json['subject'] as String,
      description:
          (json['description'] ?? json['descriptions'] ?? '') as String,
      filePath: (json['filePath'] ?? json['filepath']) as String,
      uploadDate: DateTime.parse(json['uploadDate'] as String),
      syncStatus: (json['syncStatus'] ?? json['status'] ?? 'Pending') as String,
    );
  }
}
