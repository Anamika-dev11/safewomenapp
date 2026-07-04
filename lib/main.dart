import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:safe_women/screen/firebase_test_screen.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Safe Women",

      initialRoute: "/",

      getPages: [
        GetPage(name: "/", page: () => FirebaseTestScreen()),

        // GetPage(name: "/splash", page: () => const SplashScreen()),
        // GetPage(name: "/onboarding", page: () => const OnBoardingPage()),
        // GetPage(name: "/login", page: () => const LoginPage()),
        // GetPage(name: "/register", page: () => const RegisterPage()),
        // GetPage(name: "/home", page: () => const HomePage()),
        // GetPage(name: "/profile", page: () => const ProfilePage()),
        // GetPage(name: "/settings", page: () => const SettingsPage()),
        // GetPage(name: "/sos", page: () => const SOSPage()),
        // GetPage(name: "/community", page: () => const CommunityPage()),
        // GetPage(name: "/resources", page: () => const ResourcesPage()),
        // GetPage(name: "/events", page: () => const EventsPage()),
        // GetPage(name: "/news", page: () => const NewsPage()),
      ],
    );
  }
}
