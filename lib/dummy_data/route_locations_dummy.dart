import '../models/route_location_model.dart';

class RouteLocationsDummy {
  RouteLocationsDummy._();

  static final List<RouteLocationModel> locations = [
    RouteLocationModel(
      locationId: "location001",
      latitude: 26.144500,
      longitude: 91.736200,
      speed: 18.5,
      accuracy: 4.2,
      heading: 90.0,
      altitude: 56.0,
      timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
    ),

    RouteLocationModel(
      locationId: "location002",
      latitude: 26.145100,
      longitude: 91.737000,
      speed: 21.3,
      accuracy: 3.5,
      heading: 95.0,
      altitude: 57.0,
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
    ),

    RouteLocationModel(
      locationId: "location003",
      latitude: 26.146000,
      longitude: 91.738100,
      speed: 20.8,
      accuracy: 3.8,
      heading: 92.0,
      altitude: 58.0,
      timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
    ),
  ];
}
