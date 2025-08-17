
import 'package:flutter/material.dart';
import 'package:inspira_app/core/AppColors.dart';
import 'package:lottie/lottie.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
        body: ListView(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.1),

            Center(
              child: Text(
                "INSPIRA",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
                  ,
                ),
              ),
            ),

            // Línea de separación
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 50,
                right: 50,
              ),
              child: Container(
                width: double.infinity,
                height: 2,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            // Subtítulo
            Center(
              child: Text(
                textAlign: TextAlign.center,
                "Aprende de forma\ninteligente",
                style: TextStyle(fontSize: 20,color: Colors.white),
              ),
            ),

            // Espaciado
            SizedBox(height: 50),

            //Animacion
            Center(
              child: Lottie.network('https://lottie.host/d71f4c86-9409-4288-9943-f1f5f5924197/anfdjnIPew.json')
            ),


            Padding(
              padding: const EdgeInsets.only(top: 40.0,left: 20,right: 20),
              child: Text(
                textAlign: TextAlign.center,
                "Inicia tu camino",
                style: TextStyle(fontSize: 18,color: Colors.white),
              ),
            ),



            // Botón Login
            Padding(
              padding: const EdgeInsets.only(top: 30,left: 70,right: 70),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Acción para login
                    Navigator.pushNamed(context, 'login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 16),

            // Botón Register
            Padding(
              padding:  const EdgeInsets.only(top: 10,left: 70,right: 70),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'register');
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.white, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.transparent,
                  ),
                  child: Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            Spacer(flex: 2,)


          ],
        ),
    );
  }
}
