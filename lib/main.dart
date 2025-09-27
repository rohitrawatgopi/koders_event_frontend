import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:hive_flutter/adapters.dart';

import 'package:student/features/auth/ui/login.dart';
import 'package:student/features/auth/ui/signup.dart';
import 'package:student/features/bottom/bottom.dart';
import 'package:student/features/bottom/search/ui/saerch.dart';
import 'package:student/hive/user.hive.dart';
import 'package:student/splsh/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('currentUser');
  Hive.registerAdapter(UserModelAdapter());

  runApp(MyApp()); // debugPaintSizeEnabled = true;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690), // apne design ke hisab se
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: "/splash",
          getPages: [
            GetPage(name: "/signup", page: () => SignUpScreen()),
           
            GetPage(name: "/splash", page: () => SplashScreen()),

            GetPage(name: "/login", page: () => LoginScreen()),
            GetPage(name: "/bottom", page: () => BottomScreen()),
            GetPage(
              name: "/search",
              page: () {
                final args = Get.arguments as Map<String, dynamic>;
                return SearchScreen(searchQuery: args["search"]);
              },
            ),
          ],
        );
      },
    );
  }
}
