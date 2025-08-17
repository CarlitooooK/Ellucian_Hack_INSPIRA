import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:inspira_app/screens/bottomnav/courses_screens.dart';
import 'package:inspira_app/screens/dashboard_screen.dart';
import 'package:inspira_app/screens/login.dart';
import 'package:inspira_app/screens/register.dart';
import 'package:inspira_app/screens/start_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar .env de forma no bloqueante
  dotenv.load(fileName: ".env").catchError((e) {
    print('⚠️ Error cargando .env: $e');
  });

  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      routes: {
        'login':(context) => LoginScreen(),
        'register':(context) => RegisterScreen(),
        'dashboard':(context) => DashboardScreen(),
        'courses':(context) => CoursesScreens()
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'GoogleSansCode'
      ),
      home: StartScreen(

      )
    );
  }
}

