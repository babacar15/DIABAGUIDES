import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/ai_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/profile_screen.dart';
import 'models/models.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const DiabaGuidesApp());
}

class DiabaGuidesApp extends StatelessWidget {
  const DiabaGuidesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DIABA GUIDES',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: '/',
      routes: {
        '/':          (_) => const SplashScreen(),
        '/onboarding':(_) => const OnboardingScreen(),
        '/login':     (_) => const LoginScreen(),
        '/register':  (_) => const RegisterScreen(),
        '/home':      (_) => const MainScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final emplacement = settings.arguments as EmplacementModel;
          return MaterialPageRoute(
            builder: (_) => DetailScreen(emplacement: emplacement),
          );
        }
        return null;
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    MapScreen(),
    AiScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0x17000000), width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined),       activeIcon: Icon(Icons.home),             label: 'Accueil'),
            BottomNavigationBarItem(icon: Icon(Icons.map_outlined),        activeIcon: Icon(Icons.map),              label: 'Carte'),
            BottomNavigationBarItem(icon: Icon(Icons.auto_awesome_outlined),activeIcon: Icon(Icons.auto_awesome),   label: 'IA Guide'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_outline),    activeIcon: Icon(Icons.favorite),         label: 'Favoris'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline),      activeIcon: Icon(Icons.person),           label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
