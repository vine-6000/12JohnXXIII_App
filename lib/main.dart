import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/services.dart';

import 'package:_12johnxxiii/loginpage.dart';
import 'package:_12johnxxiii/Phonelayout/PhoneHomepage.dart';
import 'package:_12johnxxiii/Phonelayout/Leaderboards.dart';
import 'package:_12johnxxiii/Phonelayout/Memberslist/TeachersList.dart';
import 'package:_12johnxxiii/Phonelayout/MembersList/StudentsList.dart';
import 'Phonelayout/MembersList/AppandNavbar.dart';
import 'package:_12johnxxiii/Phonelayout/Timeline(Dates)/Timeline.dart';
import 'package:_12johnxxiii/Phonelayout/Customerservice.dart';
import 'Phonelayout/LeftnavbarPages/ManageAccount.dart';
import "Phonelayout/LeftnavbarPages/AboutPhone.dart";
import 'package:_12johnxxiii/Phonelayout/Timeline(Dates)/ListOfMemories.dart';
import 'Phonelayout/LeftnavbarPages/CurrentUpdate.dart';

import 'Phonelayout/LogInSystem/ForgotPassword.dart';
import 'Phonelayout/LogInSystem/LogIn.dart';
import 'Phonelayout/LogInSystem/SignUp.dart';

import 'package:_12johnxxiii/Tabletlayout/TabletHomepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // optional
  ]);

  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // disabled on release, enabled for dev
      builder: (context) => MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const LogIn(),
      debugShowCheckedModeBanner: false,

      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),

      routes: {
        '/PhoneHomepage': (context) => const PhoneHomepage(),
        '/Leaderboards': (context) => const Leaderboards(),

        '/AppandNavbar': (context) => const AppandNavbar(),
        '/TeachersList': (context) => const TeachersList(),
        '/StudentsList': (context) => const StudentsList(),

        '/Timeline': (context) => const Timeline(),
        '/ListOfMemories': (context) => const ListOfMemories(),
        '/Customerservice': (context) => const Customerservice(),

        '/ManageAccount': (context) => const ManageAccount(),
        '/AboutPhone': (context) => const AboutPhone(),
        '/CurrentUpdate': (context) => const CurrentUpdate(),

        '/TabletHomepage': (context) => const TabletHomepage(),

        
        '/SignUp': (context) => const SignUp(),
        '/Forgotpassword': (context) => const Forgotpassword(),
        
      },
    );
  }
}
