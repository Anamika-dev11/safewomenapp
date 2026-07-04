import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/incident_report_model.dart';
import '../services/firebase_service.dart';

class IncidentReportRepository {
  IncidentReportRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String collection = "incident_reports";

  /// Create Report
  static Future<void> createReport(IncidentReportModel report) async {
    await _db.collection(collection).doc(report.reportId).set(report.toMap());
  }

  /// Get One Report
  static Future<IncidentReportModel?> getReport(String reportId) async {
    final doc = await _db.collection(collection).doc(reportId).get();

    if (!doc.exists) return null;

    return IncidentReportModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Reports
  static Future<List<IncidentReportModel>> getAllReports() async {
    final snapshot = await _db
        .collection(collection)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => IncidentReportModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Get Reports of One User
  static Future<List<IncidentReportModel>> getUserReports(String userId) async {
    final snapshot = await _db
        .collection(collection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => IncidentReportModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Report
  static Future<void> updateReport(IncidentReportModel report) async {
    await _db
        .collection(collection)
        .doc(report.reportId)
        .update(report.toMap());
  }

  /// Update Status
  static Future<void> updateStatus({
    required String reportId,
    required String status,
  }) async {
    await _db.collection(collection).doc(reportId).update({"status": status});
  }

  /// Delete Report
  static Future<void> deleteReport(String reportId) async {
    await _db.collection(collection).doc(reportId).delete();
  }

  /// Stream Reports
  static Stream<List<IncidentReportModel>> streamReports() {
    return _db
        .collection(collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => IncidentReportModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}
