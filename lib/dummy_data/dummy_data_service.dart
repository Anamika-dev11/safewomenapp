import 'package:flutter/foundation.dart';

import 'package:safe_women/dummy_data/admin_dummy.dart';
import 'package:safe_women/dummy_data/analytics_dummy.dart';
import 'package:safe_women/dummy_data/app_settings_dummy.dart';
import 'package:safe_women/dummy_data/career_resources_dummy.dart';
import 'package:safe_women/dummy_data/comments_dummy.dart';
import 'package:safe_women/dummy_data/community_posts_dummy.dart';
import 'package:safe_women/dummy_data/contacts_dummy.dart';
import 'package:safe_women/dummy_data/evidence_dummy.dart';
import 'package:safe_women/dummy_data/fake_calls_dummy.dart';
import 'package:safe_women/dummy_data/incident_report_dummy.dart';
import 'package:safe_women/dummy_data/legal_resources_dummy.dart';
import 'package:safe_women/dummy_data/notifications_dummy.dart';
import 'package:safe_women/dummy_data/route_locations_dummy.dart';
import 'package:safe_women/dummy_data/routes_dummy.dart';
import 'package:safe_women/dummy_data/safety_checkins_dummy.dart';
import 'package:safe_women/dummy_data/self_defense_dummy.dart';
import 'package:safe_women/dummy_data/sos_dummy.dart';
import 'package:safe_women/dummy_data/users_dummy.dart';
import 'package:safe_women/dummy_data/volunteer_dummy.dart';
import 'package:safe_women/dummy_data/volunteer_request_dummy.dart';

import '../repositories/admin_repository.dart';
import '../repositories/analytics_repository.dart';
import '../repositories/app_settings_repository.dart';
import '../repositories/career_resource_repository.dart';
import '../repositories/comment_repository.dart';
import '../repositories/community_post_repository.dart';
import '../repositories/evidence_repository.dart';
import '../repositories/fake_call_repository.dart';
import '../repositories/incident_report_repository.dart';
import '../repositories/legal_resource_repository.dart';
import '../repositories/notificaton_repository.dart';
import '../repositories/route_location_repository.dart';
import '../repositories/route_repository.dart';
import '../repositories/safety_checkin_repository.dart';
import '../repositories/self_defense_repository.dart';
import '../repositories/sos_repository.dart';
import '../repositories/trusted_contact_repository.dart';
import '../repositories/user_repository.dart';
import '../repositories/volunteer_repository.dart';
import '../repositories/volunteer_request_repository.dart';

class DummyDataService {
  DummyDataService._();

  static const String userId = "user001";
  static const String routeId = "route001";

  static Future<void> uploadAllDummyData() async {
    Future<void> upload(String title, Future<void> Function() action) async {
      try {
        debugPrint("Uploading $title...");
        await action();
        debugPrint("SUCCESS : $title");
      } catch (e, s) {
        debugPrint("FAILED : $title");
        debugPrint(e.toString());
        debugPrint(s.toString());
      }
    }

    // USERS
    await upload("Users", () async {
      for (final user in UsersDummy.users) {
        await UserRepository.createUser(user);
      }
    });

    // TRUSTED CONTACTS
    await upload("Trusted Contacts", () async {
      for (final contact in ContactsDummy.contacts) {
        await TrustedContactRepository.createContact(
          userId: userId,
          contact: contact,
        );
      }
    });

    // SOS
    await upload("SOS", () async {
      for (final sos in SosDummy.sosList) {
        await SosRepository.createSOS(userId: userId, sos: sos);
      }
    });

    // SELF DEFENSE
    await upload("Self Defense", () async {
      for (final lesson in SelfDefenseDummy.lessons) {
        await SelfDefenseRepository.createLesson(lesson);
      }
    });

    // SAFETY CHECKINS
    await upload("Safety CheckIns", () async {
      for (final checkIn in SafetyCheckInsDummy.checkIns) {
        await SafetyCheckInRepository.createCheckIn(
          userId: userId,
          checkIn: checkIn,
        );
      }
    });

    // ROUTES
    await upload("Routes", () async {
      for (final route in RoutesDummy.routes) {
        await RouteRepository.createRoute(userId: route.userId, route: route);
      }
    });

    // ROUTE LOCATIONS
    await upload("Route Locations", () async {
      for (final location in RouteLocationsDummy.locations) {
        await RouteLocationRepository.addLocation(
          userId: userId,
          routeId: routeId,
          location: location,
        );
      }
    });

    // NOTIFICATIONS
    await upload("Notifications", () async {
      for (final notification in NotificationsDummy.notifications) {
        await NotificationRepository.createNotification(
          userId: userId,
          notification: notification,
        );
      }
    });

    // LEGAL RESOURCES
    await upload("Legal Resources", () async {
      for (final resource in LegalResourcesDummy.resources) {
        await LegalResourceRepository.createResource(resource);
      }
    });

    // INCIDENT REPORTS
    await upload("Incident Reports", () async {
      for (final report in IncidentReportsDummy.reports) {
        await IncidentReportRepository.createReport(report);
      }
    });

    // FAKE CALLS
    await upload("Fake Calls", () async {
      for (final call in FakeCallsDummy.fakeCalls) {
        await FakeCallRepository.createFakeCall(userId: userId, fakeCall: call);
      }
    });

    // EVIDENCE
    await upload("Evidence", () async {
      for (final evidence in EvidenceDummy.evidenceList) {
        await EvidenceRepository.uploadEvidence(
          userId: userId,
          evidence: evidence,
        );
      }
    });

    // COMMUNITY POSTS
    await upload("Community Posts", () async {
      for (final post in CommunityPostsDummy.posts) {
        await CommunityPostRepository.createPost(post);
      }
    });

    // COMMENTS
    await upload("Comments", () async {
      for (final comment in CommentsDummy.comments) {
        await CommentRepository.addComment(
          postId: comment.postId,
          comment: comment,
        );
      }
    });

    // CAREER RESOURCES
    await upload("Career Resources", () async {
      for (final resource in CareerResourcesDummy.resources) {
        await CareerResourceRepository.createResource(resource);
      }
    });

    // APP SETTINGS
    await upload("App Settings", () async {
      await AppSettingsRepository().save(AppSettingsDummy.data);
    });

    // ANALYTICS
    await upload("Analytics", () async {
      await AnalyticsRepository().save(AnalyticsDummy.data);
    });

    // ADMINS
    await upload("Admins", () async {
      final repository = AdminRepository();
      for (final admin in AdminDummy.admins) {
        await repository.create(admin);
      }
    });

    // VOLUNTEERS
    await upload("Volunteers", () async {
      final repository = VolunteerRepository();
      for (final volunteer in VolunteerDummy.volunteers) {
        await repository.create(volunteer);
      }
    });

    // VOLUNTEER REQUESTS
    await upload("Volunteer Requests", () async {
      final repository = VolunteerRequestRepository.instance;
      for (final request in DummyVolunteerRequestData.volunteerRequests) {
        await repository.createVolunteerRequest(request);
      }
    });

    debugPrint("ALL DUMMY DATA UPLOADED");
  }
}
