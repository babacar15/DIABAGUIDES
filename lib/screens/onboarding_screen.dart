import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  final List<_OnbData> _pages = [
    _OnbData(
      emoji: '🗺️',
      color: AppColors.primaryLight,
      accentColor: AppColors.primary,
      tag: 'CARTE INTERACTIVE',
      title: 'Trouvez n\'importe quel lieu',
      desc: 'Marchés, hôtels, restaurants, fournisseurs — tous les lieux importants pour les commerçants africains en Chine, sur une seule carte.',
    ),
    _OnbData(
      emoji: '🤝',
      color: AppColors.goldLight,
      accentColor: AppColors.gold,
      tag: 'RÉSEAU FOURNISSEURS',
      title: 'Connectez-vous aux bons contacts',
      desc: 'Accédez directement aux fournisseurs, guides et traducteurs avec leurs numéros WeChat et WhatsApp. Plus besoin d\'intermédiaires.',
    ),
    _OnbData(
      emoji: '🤖',
      color: AppColors.successLight,
      accentColor: AppColors.success,
      tag: 'ASSISTANT IA',
      title: 'Un guide IA dans votre poche',
      desc: 'Posez vos questions en français : "Où acheter des chaussures à Guangzhou ?" — votre assistant répond avec les marchés et directions.',
    ),
  ];

  void _next() {
    if (_page < _pages.length - 1) {
      _ctrl.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      Navigator.pushReplacementNamed(context, '/register');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _ctrl,
              onPageChanged: (i) => setState(() => _page = i),
              itemCount: _pages.length,
              itemBuilder: (_, i) => _OnbPage(data: _pages[i]),
            ),
          ),
          // Bottom controls
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 36),
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _ctrl,
                  count: _pages.length,
                  effect: ExpandingDotsEffect(
                    activeDotColor: _pages[_page].accentColor,
                    dotColor: AppColors.subtle,
                    dotHeight: 6,
                    dotWidth: 6,
                    expansionFactor: 3,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(context, '/register'),
                      child: Text('Passer', style: GoogleFonts.sora(fontSize: 13, color: AppColors.subtle)),
                    ),
                    GestureDetector(
                      onTap: _next,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
                        decoration: BoxDecoration(
                          color: _pages[_page].accentColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _page == _pages.length - 1 ? 'Créer un compte' : 'Suivant',
                              style: GoogleFonts.sora(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnbData {
  final String emoji, color2 = '', tag, title, desc;
  final Color color, accentColor;
  _OnbData({required this.emoji, required this.color, required this.accentColor, required this.tag, required this.title, required this.desc});
}

class _OnbPage extends StatelessWidget {
  final _OnbData data;
  const _OnbPage({required this.data});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: data.color,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(data.emoji, style: const TextStyle(fontSize: 72)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                    decoration: BoxDecoration(
                      color: data.accentColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(data.tag, style: GoogleFonts.sora(fontSize: 10, fontWeight: FontWeight.w700, color: data.accentColor, letterSpacing: 0.8)),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data.title, style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.dark)),
              const SizedBox(height: 10),
              Text(data.desc, style: GoogleFonts.sora(fontSize: 13, color: AppColors.muted, height: 1.7)),
            ],
          ),
        ),
      ],
    );
  }
}
