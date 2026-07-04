import '../models/evidence_model.dart';

class EvidenceDummy {
  EvidenceDummy._();

  static final List<EvidenceModel> evidenceList = [
    EvidenceModel(
      evidenceId: "evidence001",
      type: "image",
      fileUrl: "https://example.com/evidence/image1.jpg",
      fileName: "incident_photo.jpg",
      description: "Photo captured during emergency.",
      encrypted: true,
      uploadedBy: "user001",
      relatedSosId: "sos001",
      uploadedAt: DateTime.now(),
    ),

    EvidenceModel(
      evidenceId: "evidence002",
      type: "video",
      fileUrl: "https://example.com/evidence/video1.mp4",
      fileName: "street_recording.mp4",
      description: "Short video recorded while travelling.",
      encrypted: true,
      uploadedBy: "user001",
      relatedSosId: "sos001",
      uploadedAt: DateTime.now(),
    ),

    EvidenceModel(
      evidenceId: "evidence003",
      type: "audio",
      fileUrl: "https://example.com/evidence/audio1.mp3",
      fileName: "voice_recording.mp3",
      description: "Voice recording for incident proof.",
      encrypted: true,
      uploadedBy: "user001",
      relatedSosId: "sos002",
      uploadedAt: DateTime.now(),
    ),

    EvidenceModel(
      evidenceId: "evidence004",
      type: "document",
      fileUrl: "https://example.com/evidence/report.pdf",
      fileName: "police_report.pdf",
      description: "Police complaint copy.",
      encrypted: true,
      uploadedBy: "user001",
      relatedSosId: "",
      uploadedAt: DateTime.now(),
    ),
  ];
}
