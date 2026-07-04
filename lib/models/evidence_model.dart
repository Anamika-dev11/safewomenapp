import 'package:cloud_firestore/cloud_firestore.dart';

class EvidenceModel {
  final String evidenceId;
  final String type;
  // image, video, audio, document

  final String fileUrl;
  final String fileName;
  final String description;

  final bool encrypted;

  final String uploadedBy;
  final String relatedSosId;

  final DateTime? uploadedAt;

  const EvidenceModel({
    required this.evidenceId,
    required this.type,
    required this.fileUrl,
    required this.fileName,
    required this.description,
    required this.encrypted,
    required this.uploadedBy,
    required this.relatedSosId,
    this.uploadedAt,
  });

  /// Empty Model
  factory EvidenceModel.empty() {
    return const EvidenceModel(
      evidenceId: '',
      type: 'image',
      fileUrl: '',
      fileName: '',
      description: '',
      encrypted: true,
      uploadedBy: '',
      relatedSosId: '',
      uploadedAt: null,
    );
  }

  /// Firestore -> Model
  factory EvidenceModel.fromMap(Map<String, dynamic> map, String documentId) {
    return EvidenceModel(
      evidenceId: documentId,
      type: map['type'] ?? 'image',
      fileUrl: map['fileUrl'] ?? '',
      fileName: map['fileName'] ?? '',
      description: map['description'] ?? '',
      encrypted: map['encrypted'] ?? true,
      uploadedBy: map['uploadedBy'] ?? '',
      relatedSosId: map['relatedSosId'] ?? '',
      uploadedAt: (map['uploadedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'fileUrl': fileUrl,
      'fileName': fileName,
      'description': description,
      'encrypted': encrypted,
      'uploadedBy': uploadedBy,
      'relatedSosId': relatedSosId,
      'uploadedAt': uploadedAt != null
          ? Timestamp.fromDate(uploadedAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  EvidenceModel copyWith({
    String? evidenceId,
    String? type,
    String? fileUrl,
    String? fileName,
    String? description,
    bool? encrypted,
    String? uploadedBy,
    String? relatedSosId,
    DateTime? uploadedAt,
  }) {
    return EvidenceModel(
      evidenceId: evidenceId ?? this.evidenceId,
      type: type ?? this.type,
      fileUrl: fileUrl ?? this.fileUrl,
      fileName: fileName ?? this.fileName,
      description: description ?? this.description,
      encrypted: encrypted ?? this.encrypted,
      uploadedBy: uploadedBy ?? this.uploadedBy,
      relatedSosId: relatedSosId ?? this.relatedSosId,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  @override
  String toString() {
    return '''
EvidenceModel(
  evidenceId: $evidenceId,
  type: $type,
  fileName: $fileName,
  encrypted: $encrypted
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EvidenceModel &&
          runtimeType == other.runtimeType &&
          evidenceId == other.evidenceId;

  @override
  int get hashCode => evidenceId.hashCode;
}
