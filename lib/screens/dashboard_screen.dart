import 'package:flutter/material.dart';
import 'package:inspira_app/screens/bottomnav/courses_screens.dart';
import 'package:inspira_app/screens/bottomnav/home_screen.dart';
import 'package:inspira_app/screens/bottomnav/profile_screen.dart';
import 'package:inspira_app/screens/bottomnav/routes_screen.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedBottomIndex = 0;

  // Lista de pantallas que vas a mostrar en cada tab
  final List<Widget> _screens = [
    const HomeScreen(),       // Pantalla principal
    const CoursesScreens(),    // Cursos
     RoutesGenerate(),   // Progreso
    const ProfileScreen(),    // Perfil
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedBottomIndex], // Muestra la pantalla seleccionada
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildBottomNavigation() {
    return BottomNavigationBar(
      currentIndex: _selectedBottomIndex,
      onTap: (index) {
        setState(() {
          _selectedBottomIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF1a1a2e),
      unselectedItemColor: Colors.grey[500],
      backgroundColor: Colors.white,
      elevation: 0,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Inicio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school_outlined),
          activeIcon: Icon(Icons.school),
          label: 'Cursos',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.trending_up_outlined),
          activeIcon: Icon(Icons.trending_up),
          label: 'Aprendizaje',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Perfil',
        ),
      ],
    );
  }
}
