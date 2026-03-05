import 'package:e_learning_app/core/networking/supabase_services.dart';
import 'package:e_learning_app/core/routing/app_router.dart';
import 'package:e_learning_app/core/routing/routes.dart';
import 'package:e_learning_app/features/auth/persentation/screens/login_screen.dart';
import 'package:e_learning_app/features/bloc%20observer.dart';
import 'package:e_learning_app/features/layout/screens/layout_bottom_nav_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  Bloc.observer = MyBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseServices.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_, child) {
        return MaterialApp(
          theme: ThemeData(scaffoldBackgroundColor: Color(0xFFFCFCFC)),
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRouter().generateRoute,
          initialRoute: AppRoutes.signUpScreen,
        );
      },
    );
  }
}
