import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fade  = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack));
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 3), _navigate);
  }

  void _navigate() {
    final prefs = false; // TODO: SharedPreferences.getBool('onboarding_done')
    if (mounted) Navigator.pushReplacementNamed(context, prefs ? '/login' : '/onboarding');
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // Fond décoratif
          Positioned(
            top: -80, right: -80,
            child: Container(
              width: 280, height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: 120, left: -60,
            child: Container(
              width: 200, height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04),
              ),
            ),
          ),
          // Contenu
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Container(
                      width: 88, height: 88,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(Icons.location_on, color: AppColors.primary, size: 44),
                    ),
                    const SizedBox(height: 20),
                    Text('DIABA GUIDES',
                      style: GoogleFonts.sora(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 1.5)),
                    const SizedBox(height: 8),
                    Text('Le guide du commerçant africain',
                      style: GoogleFonts.sora(fontSize: 14, color: Colors.white.withOpacity(0.75))),
                  ],
                ),
              ),
            ),
          ),
          // Vague du bas
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: ClipPath(
              clipper: _WaveClipper(),
              child: Container(
                height: 180,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.only(top: 50, left: 24, right: 24),
                  child: Column(
                    children: [
                      Text('Guangzhou · Yiwu · Shenzhen · Shanghai',
                        style: GoogleFonts.sora(fontSize: 12, color: AppColors.muted)),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildActionBtn(context, 'Commencer', AppColors.primary, Colors.white, '/onboarding'),
                          const SizedBox(width: 12),
                          _buildActionBtn(context, 'Connexion', Colors.transparent, AppColors.primary, '/login', border: true),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(BuildContext context, String label, Color bg, Color fg, String route, {bool border = false}) {
    return GestureDetector(
      onTap: () => Navigator.pushReplacementNamed(context, route),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: border ? Border.all(color: AppColors.primary, width: 1.5) : null,
        ),
        child: Text(label, style: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
      ),
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 40);
    path.quadraticBezierTo(size.width * 0.25, 0, size.width * 0.5, 20);
    path.quadraticBezierTo(size.width * 0.75, 40, size.width, 10);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }
  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => false;
}
