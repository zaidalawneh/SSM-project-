import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my/firebase_options.dart';
import 'package:my/pages/homepages/customerhome.dart';
import 'package:my/pages/homepages/technicianhomepagewidgets/activejob.dart';
import 'package:my/pages/homepages/technicianhomepagewidgets/requestdetails.dart';
import 'package:my/pages/homepages/technicianhome.dart';
import 'package:my/pages/loginpage/login.dart';
import 'package:my/pages/loginpage/register.dart';
import 'package:my/pages/request/choosetechnician.dart';
import 'package:my/pages/request/newrequest.dart';
import 'package:my/pages/request/tracking_page.dart';
import 'package:my/pages/splash.dart';

void main() async {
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
      title: 'SSM App',

      initialRoute: '/splash',

      getPages: [
        GetPage(name: '/splash', page: () => SplashScreen()),
        GetPage(name: '/login', page: () => LoginPage()),
        GetPage(name: '/register', page: () => Register()),
        GetPage(name: '/customerhome', page: () => CustomerHome()),
        GetPage(name: '/technicianhome', page: () => TechnicianHome()),
        GetPage(name: '/newrequest', page: () => NewRequest()),
        GetPage(name: '/choosetechnician', page: () => ChooseTechnician()),
        GetPage(name: '/requestdetails', page: () => RequestDetailsPage()),
        GetPage(name: '/activejob', page: () => ActiveJobPage()),
        GetPage(name: '/tracking', page: () => TrackingPage()),
      ],
    );
  }
}
