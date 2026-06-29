import 'package:flutter/material.dart';
import 'package:form_details/dashboard/local_storage.dart';
import 'package:form_details/dashboard/student_dashboard.dart';
import 'package:form_details/dashboard/teacher_dashboard.dart';
import 'package:form_details/utils/app_routs.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'login_screen/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(LocalStorage.loginBoxName);
  await Hive.openBox(LocalStorage.pdfBoxName);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PDF Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B62FF)),
        useMaterial3: true,
      ),
      initialRoute: AppRouts.login,
      getPages: [
        GetPage(name: AppRouts.login, page: () => const LoginPage()),
        GetPage(
          name: AppRouts.teacherDashboard,
          page: () => const TeacherDashboard(),
        ),
        GetPage(
          name: AppRouts.studentDashboard,
          page: () => const StudentDashboard(),
        ),
      ],
    );
  }
}
